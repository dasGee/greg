extends Node
@warning_ignore("unused_signal")
signal toolr
@warning_ignore("unused_signal")
signal textChanging
@warning_ignore("unused_signal")
signal boxed
@warning_ignore("unused_signal")
signal scored
@warning_ignore("unused_signal")
signal healthChange
@warning_ignore("unused_signal")
signal switcherood

var toolsAvailable: Array

var mantex: bool = false

var levelExit: Vector2

var canHealth: bool = true
var maxhealth: float = 100
var health: float = 100:
	set(val):
		if canHealth == true and not val - health > 0:
			if val - health < -2:
				healthChange.emit(val)
		health = val

var orb: int = 0:
	set(val):
		orb = val
var scrap: int = 0:
	set(val):
		if val <= 30:
			scrap=val
		elif val >30:
			scrap = 30
			score+=10
var ammo: int = 0
var text: String
var lock = false

var curHub = "res://levle/hubWorld.tscn"

var tempscore

var popos: Vector2 = Vector2(0, 0)

var maxwater = 1000.0
var water = 1000.0
var inwater = false

var switcheroo = false:
	set(val):
		switcheroo = val
		switcherood.emit()

var currentLevelPath: String
var currentLevel: String
var timeC: float
var timeN: float
var timeSp: float
var finalhealth: float

var got: int
var score: int = 0:
	set(val):
		got = val - score
		score = val
		scored.emit(val)
var enScore: int = 0
var finalscore: int

var boxBurn = 0:
	set(val):
		boxBurn = val
		boxed.emit()

var current: int = 0

var DefaultTools = {
1: "none", 
2: "none", 
3: "none", 
4: "none", 
}
var tools = {
1: load("res://scene/gregtool/openHand.tscn"), 
2: load("res://scene/gregtool/openHand.tscn"), 
3: load("res://scene/gregtool/openHand.tscn"), 
4: load("res://scene/gregtool/openHand.tscn"), 
}



var config = ConfigFile.new()
var err = config.load("user://Greg.cfg")

func _ready():
	DefaultTools = {
1: config.get_value("things", "DefTools1","none"), 
2: config.get_value("things", "DefTools2","none"), 
3: config.get_value("things", "DefTools3","none"), 
4: config.get_value("things", "DefTools4","none"), 
}

	orb = config.get_value("things", "orbs", 0)
	config.save("user://Greg.cfg")

func _physics_process(_delta: float):
	if maxhealth < health:
		health = maxhealth
	if health <= 0:
		water = 1000
		canHealth = true
		health = 100
		lock = false
		tools = DefaultTools
		scrap = 0
		get_tree().change_scene_to_file("res://scene/verymisc/died.tscn")
	if inwater == true:
		g.inwater = false
		water -= 2
	elif water < 1000:
		water += 1.75
	if water <= 0:
		water = 1
		health -= 1



func _on_score_dec_timeout() -> void :
	if score > 0:
		g.score -= 1
