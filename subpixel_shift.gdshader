shader_type canvas_item;

uniform vec2 subpixel_offset = vec2(0.0, 0.0);

void vertex() {
	VERTEX += subpixel_offset;
}