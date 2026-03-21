extends AnimatedSprite2D
 
@export var items : Array[Item]
 
func interact():
	UI.open_mode(UI.MODE.SHOP,items)
