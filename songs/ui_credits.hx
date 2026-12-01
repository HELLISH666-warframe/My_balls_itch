//Reformated by @ItsLJcool, and altered more by earframe.
if (!Assets.exists(Paths.file("songs/" + curSong + "/credits.txt"))) return;
import flixel.text.FlxTextBorderStyle;

var credits:FlxText;
var creditBG:FlxSprite;
function credits() {
    credits = new FlxText(0,0,0,Assets.getText(Paths.file("songs/" + PlayState.SONG.meta.name + "/credits.txt"))).setFormat(Paths.font("w95.otf"),24,FlxColor.WHITE,'center',FlxTextBorderStyle.OUTLINE,FlxColor.BLACK);
    credits.scrollFactor.set();
    credits.screenCenter();

    add(creditBG = new FlxSprite().makeSolid(600,FlxG.height+10,FlxColor.BLACK)).screenCenter();
    creditBG.scrollFactor.set();
    creditBG.alpha = 0.0001; // renders but doesn't show. if it's 0, then it doesn't render.

    creditBG.camera = credits.camera = camHUD;

    add(credits);
    FlxTween.tween(credits, {y: credits.y}, 0.5);
    credits.y = FlxG.camera.scroll.y+FlxG.height+40;
    FlxTween.tween(creditBG, {alpha: 0.5}, 0.5);
    for (die in [credits, creditBG]) FlxTween.tween(die, {alpha: 0}, 0.5, {startDelay: 5, onComplete: function(twn:FlxTween){die.destroy();}});
}