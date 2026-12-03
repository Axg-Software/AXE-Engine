package states;

import axe.objects.AxH;
import axe.objects.WaterMark;
import flixel.FlxG;
import flixel.FlxState;
import flixel.text.FlxText;
import flixel.util.FlxColor;
import openfl.system.System;

class MenuState extends FlxState
{
	var menuText:FlxText = new FlxText(0, 0, FlxG.width, "[GAME TITLE HERE]");
	var startButton:FlxText = new FlxText(0, 128, FlxG.width, "New Game");
	var creditsButton:FlxText = new FlxText(0, 192, FlxG.width, "Credits");
	var optionsButton:FlxText = new FlxText(0, 256, FlxG.width, "Options");
	var exitButton:FlxText = new FlxText(0, 320, FlxG.width, "Exit");
	var waterMark:FlxText;

	override function create()
	{
		super.create();
		FlxG.mouse.visible = true;

		waterMark = new WaterMark();

		menuText.setFormat(AssetPaths.novem_____ttf, 72, FlxColor.WHITE, FlxTextAlign.LEFT);
		startButton.setFormat(AssetPaths.novem_____ttf, 64, FlxColor.WHITE, FlxTextAlign.LEFT);
		creditsButton.setFormat(AssetPaths.novem_____ttf, 64, FlxColor.WHITE, FlxTextAlign.LEFT);
		optionsButton.setFormat(AssetPaths.novem_____ttf, 64, FlxColor.WHITE, FlxTextAlign.LEFT);
		exitButton.setFormat(AssetPaths.novem_____ttf, 64, FlxColor.WHITE, FlxTextAlign.LEFT);

		add(menuText);
		add(startButton);
		add(creditsButton);
		add(optionsButton);
		add(exitButton);
	}

	override function update(elapsed:Float)
	{
		super.update(elapsed);

		if (FlxG.keys.pressed.V)
		{
			add(waterMark);
		}
		else
		{
			remove(waterMark);
		}

		if (FlxG.mouse.overlaps(startButton) && FlxG.mouse.justPressed)
		{
			FlxG.switchState(PlayState.new);
		}
		else if (FlxG.mouse.overlaps(creditsButton) && FlxG.mouse.justPressed)
		{
			FlxG.switchState(CreditState.new);
		}
		else if (FlxG.mouse.overlaps(optionsButton) && FlxG.mouse.justPressed)
		{
			FlxG.switchState(OptionsState.new);
		}
		else if (FlxG.mouse.overlaps(exitButton) && FlxG.mouse.justPressed)
		{
			System.exit(0);
		}

		AxH.changeColorOfButtonWhenHovering(startButton, FlxColor.RED, FlxColor.WHITE);
		AxH.changeColorOfButtonWhenHovering(creditsButton, FlxColor.RED, FlxColor.WHITE);
		AxH.changeColorOfButtonWhenHovering(optionsButton, FlxColor.RED, FlxColor.WHITE);
		AxH.changeColorOfButtonWhenHovering(exitButton, FlxColor.RED, FlxColor.WHITE);
	}
}
