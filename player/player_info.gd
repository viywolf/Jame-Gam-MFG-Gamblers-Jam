extends Node

var colours: Dictionary = {
	"blue": Color(0.473, 0.658, 0.949, 1.0),
	"yellow": Color(0.862, 0.799, 0.33, 1.0),
	"green": Color(0.604, 0.732, 0.492, 1.0),
	"purple": Color(0.734, 0.477, 0.863, 1.0),
	"pink": Color(0.951, 0.46, 0.884, 1.0),
	"red": Color(0.69, 0.269, 0.199, 1.0),
	"brown": Color(0.514, 0.348, 0.196, 1.0),
	"black": Color(0.0, 0.0, 0.0, 1.0),
}

var player_name: String = ""
var accessory: String
var colour: Color = colours["blue"]


var music_on: bool = true
var accessible_mode: bool = false
var lag_on: bool = true
