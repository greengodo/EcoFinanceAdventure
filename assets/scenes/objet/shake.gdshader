shader_type canvas_item;

// Uniform variables allow adjusting shake intensity and speed externally
uniform float shake_intensity = 0.0; // Controls how strong the shake effect is
uniform float shake_speed = 30.0; // Controls how fast the shake oscillation occurs

void vertex() {
	    // Initialize a 2D vector to store the shake offset, starting at zero
	    vec2 shake = vec2(0,0);

	// Apply shaking only to vertices with a negative y-coordinate (typically the upper part of a sprite)
	    if( VERTEX.y < 0.0 ) {
	        // Compute a horizontal shake effect using a sine wave function
	        // The shake oscillates over time (TIME * shake_speed) and is influenced by the vertex's y-position
		       shake.x = sin(TIME * shake_speed + VERTEX.y) * shake_intensity;
 	   }

 	// Apply the computed shake to the vertex position
 	VERTEX.xy += shake;
}