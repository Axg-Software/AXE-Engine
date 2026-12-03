package states;

import axe.objects.AxH;
import flixel.FlxG;
import flixel.FlxState;
import flixel.text.FlxText;
import flixel.util.FlxColor;

class CreditState extends FlxState
{
	var backToMenu:FlxText = new FlxText(0, 632, FlxG.width, "Back to menu");
	var credits:FlxText = new FlxText(0, 0, FlxG.width, "Axuko: Everything");

	// (You can obv remove me from the credits if you want to lol)

	override public function create()
	{
		super.create();

		credits.setFormat(AssetPaths.novem_____ttf, 64, FlxColor.WHITE, FlxTextAlign.CENTER);
		backToMenu.setFormat(AssetPaths.novem_____ttf, 64, FlxColor.WHITE, FlxTextAlign.LEFT);

		add(backToMenu);
		add(credits);
	}

	override public function update(elapsed:Float)
	{
		super.update(elapsed);

		if (FlxG.mouse.overlaps(backToMenu) && FlxG.mouse.justPressed)
		{
			FlxG.switchState(MenuState.new);
		}
		AxH.changeColorOfButtonWhenHovering(backToMenu, FlxColor.RED, FlxColor.WHITE);
	}
}
