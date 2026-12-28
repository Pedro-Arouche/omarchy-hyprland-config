#version 300 es
precision highp float;

in vec2 v_texcoord;
out vec4 fragColor;
uniform sampler2D tex;

void main() {
    vec4 color = texture(tex, v_texcoord);

    // Grid spacing: 4 pixels
    float x = mod(gl_FragCoord.x, 4.0);
    float y = mod(gl_FragCoord.y, 4.0);

    // Subtle horizontal and vertical lines
    float gridX = 1.0 - step(1.0, x);
    float gridY = 1.0 - step(1.0, y);
    float grid = max(gridX, gridY);

    color.rgb *= 1.0 - grid * 0.12;

    fragColor = color;
}
