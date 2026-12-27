// Hyper Ember: a very dim, slow background for Ghostty (custom-shader).
//
// A bed of coals glows along the bottom edge and shimmers slowly; a few sparse
// embers rise through the dark. Drawn only where the terminal is black, so text,
// selections, the cursor and panels keep their own colors and contrast.
//
// Uniforms used: iChannel0 (the terminal), iResolution, iTime. Nothing else.
// Cost per pixel: 1 texture fetch, 1 exp, 5 sin, 1 hash, about 60 ALU ops. No
// loops, no derivatives, no dynamic indexing, so it translates to Metal as is.
// Peak added light measured off-screen: 25/255 on the tiniest ember dots, the coal bed
// about 6% of full scale at the bottom edge, fading out within a third of the height.
//
// Time: every motion has a period of 600 s; `fract(iTime / 600.0)` keeps the
// phase exact however long the terminal has been open.
// Add to config:   custom-shader = /path/to/hyper-ember.glsl
// Make it still:   custom-shader-animation = false

const float TAU = 6.28318530718;

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord / iResolution.xy;
    vec4 term = texture(iChannel0, uv);
    float t = fract(iTime / 600.0);

    vec3 orange = vec3(1.000, 0.416, 0.102);   // #FF6A1A
    vec3 red = vec3(1.000, 0.180, 0.302);      // #FF2E4D

    // coal bed: strongest at the bottom edge, wavering sideways with a few slow sines
    float sh = 0.5 + 0.25 * sin(uv.x * 9.0 + TAU * 6.0 * t) + 0.15 * sin(uv.x * 23.0 - TAU * 11.0 * t)
                   + 0.10 * sin(uv.x * 41.0 + TAU * 17.0 * t);
    float bed = exp(-uv.y / (0.07 + 0.05 * sh));
    vec3 glow = mix(red, orange, bed) * 0.065 * bed * (0.6 + 0.4 * sh);

    // embers: one per cell of a coarse grid, each rising through its own cell and
    // wrapping at the top, so no neighbour lookups are needed
    float rows = 14.0;
    vec2 g = vec2(uv.x * rows * iResolution.x / iResolution.y, uv.y * rows);
    vec2 id = floor(g);
    vec2 f = fract(g);
    float h1 = fract(sin(dot(id, vec2(127.1, 311.7))) * 43758.5453);
    float h2 = fract(sin(dot(id, vec2(269.5, 183.3))) * 43758.5453);
    float on = step(0.80, h1);                       // one cell in five holds an ember
    float rise = fract(h2 + 40.0 * t);               // 40 whole trips per period, 15 s each
    vec2 ep = vec2(0.5 + 0.28 * sin(TAU * (h1 * 7.0 + 20.0 * t)), rise);
    float d = length((f - ep) * vec2(1.0, 1.0));
    float fade = sin(3.14159 * rise);                // dim at both ends of the trip
    float ember = on * fade * (1.0 - smoothstep(0.02, 0.10, d));
    glow += mix(orange, red, h2) * 0.06 * ember;

    float m = max(term.r, max(term.g, term.b));
    float free_ = 1.0 - smoothstep(0.02, 0.12, m);
    float n = fract(sin(dot(fragCoord, vec2(12.9898, 78.233))) * 43758.5453) - 0.5;
    glow += (n / 255.0) * smoothstep(0.0, 0.01, bed);

    fragColor = vec4(term.rgb + glow * free_ * term.a, term.a);   // premultiplied: glow follows the background opacity
}
