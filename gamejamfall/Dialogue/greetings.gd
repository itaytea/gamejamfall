class_name DialogueGreetings
extends RefCounted
## Written by the Dialogue Desk (Export for Godot). Which visitor greeting sets
## (v<n> in visitors.dialogue) each attribute can use. A visitor's FIRST attribute
## picks one of its sets. Edit in the Desk, or by hand and then "Import from game".

const SETS := {
	"Paranoid": [11, 12, 23],
	"Gossip": [2, 18, 24],
	"Thief": [5, 1, 25],
	"Hoarder": [15, 8],
	"Lone wolf": [3, 17],
	"Hothead": [6],
	"Nerd": [10, 13],
	"Schemer": [21, 0],
	"Charmer": [7, 19],
	"Ideologue": [16, 14],
	"Survivalist": [4, 22],
	"Team player": [9, 20],
}
