shader_type canvas_item;
// Dread: the whole picture slowly drains of colour, darkens, and the edges close in.
// `amount` goes 0..1 (GameState.dread()). The vignette is worked out on the game's
// 240x135 pixel grid, so it steps in whole pixels like the rest of the art.

uniform sampler2D screen_tex : hint_screen_texture, filter_nearest;
uniform float amount : hint_range(0.0, 1.0) = 0.0;
uniform float desaturate = 0.5;    // How much colour is lost at full dread
uniform float darken = 0.15;       // How much darker the whole screen gets
uniform float vignette = 0.6;      // How dark the very edges get
uniform vec2 game_size = vec2(240.0, 135.0);

void fragment() {
	vec3 c = texture(screen_tex, SCREEN_UV).rgb;
	float grey = dot(c, vec3(0.299, 0.587, 0.114));
	c = mix(c, vec3(grey), desaturate * amount);
	c *= 1.0 - darken * amount;
	vec2 cell = (floor(UV * game_size) + 0.5) / game_size;   // Whole game pixels
	vec2 d = (cell - 0.5) * vec2(1.0, 0.85);
	float edge = smoothstep(0.22, 0.62, length(d));
	c *= 1.0 - vignette * amount * edge;
	COLOR = vec4(c, 1.0);
}
