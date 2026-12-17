using Godot;
using System;

public partial class DrillMove : CharacterBody2D
{
	[Export] public float speed = 300.0f; // how fast it moves left and right
	[Export] public float rotateSpeed = 25f; // how fast it turns left and right

	[Export] public float maxRoations = 60f; // how far it can turn left and right

	private float rotateAngle = 0; // keep track of the drills roations

	public override void _PhysicsProcess(double delta)
	{
		Vector2 velocity = Velocity; 


		float movement = Input.GetAxis("move_left", "move_right"); 
        if (movement != 0) // see if you pressing a key
		{
			rotateAngle += rotateSpeed * movement; // update current roations with your input to changes it
			rotateAngle = Mathf.Clamp(rotateAngle, -maxRoations, maxRoations); // limits your movement to your max angle
		}

		float drillFowrads = rotateAngle / maxRoations; // get a value between 1 and -1 on how close the dirll is to being at it max angle
        velocity.X = speed * drillFowrads; // move the drill left and right by the factor it is turning

        Velocity = velocity; // applies the current horzantal movemnt
		RotationDegrees = rotateAngle; // applies the current roations of the dirll
		MoveAndSlide();
	}
}
