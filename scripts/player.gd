extends CharacterBody2D

signal died
#a signal that we can send to other nodes, or to this node- this lets the main scene know santa has crashed

const SPEED = 250.0
#how fast santa flies forwards. change me!!

const GRAVITY = 1500.0
#how strongly santa gets pulled down

const FLAP_STRENGTH = -500.0
#negative because UP is negative y in godot (i know, it's weird)

var started = false
#we're gonna wait for the very first jump before anything moves, so you have time to get ready

var alive = true

var playig = false


func _physics_process(delta: float) -> void:
	if not alive:
		return
		#if we're dead, don't do anything at all

	if Input.is_action_just_pressed("jump"):
		velocity.y = FLAP_STRENGTH
		started = true
		#we SET the y velocity here instead of adding to it, so all of the jumps seem the same

	if not started:
		return
	
	
	if not playig: 
		$AnimatedSprite2D.play()
		playig = true
	
	velocity.x = SPEED
	velocity.y += GRAVITY * delta
	#gravity adds to our downwards speed every single frame
	move_and_slide()
	if velocity.y > 0:
		$AnimatedSprite2D.stop()
	elif velocity.y < 0:
		$AnimatedSprite2D.play()
	#tilt santa's sprite up when he jumps and down when he falls
	#(we rotate the sprite and not the whole player, otherwise our collision shape would spin too!)
	$Sprite2D.rotation = clampf(velocity.y / 1000.0, -0.5, 0.8)

	if get_slide_collision_count() > 0:
		playig = false
		$AnimatedSprite2D.stop()
		die()
		#move_and_slide keeps count of everything santa bumped into this frame.
		#if that number isn't zero, he hit something

func die() -> void:
	alive = false
	died.emit()
