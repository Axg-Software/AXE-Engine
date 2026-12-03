// You can remove the watermark in your game if you want
package axe.objects;

import flixel.text.FlxText;
import flixel.util.FlxColor;

class WaterMark extends FlxText
{
	public function new()
	{
		super();
		this.width = 32;
		this.size = 16;
		this.text = "AXE Engine: V1.7.2";
		this.y = 681;
	}
}
