package
{
    import flash.text.TextField;
    import flash.text.TextFormat;
    import flash.events.TimerEvent;
    import flash.utils.Timer;

    import lesta.api.ModBase;

    public class HelloBattle extends ModBase {
        private var tf: TextField = new TextField();
        private var format: TextFormat = new TextFormat();
        private var timer: Timer = new Timer(3000, 0);

        public function HelloBattle()
        {
            super();
        }

        public override function init(): void {
            super.init();
            createTf();
            gameAPI.data.addCallBack("flash.showDamage", showDamage);
        }

        public override function fini(): void {
            super.fini();
        }

        public override function updateStage(width: Number, height: Number): void {
            super.updateStage(width, height);
        }

        public function createTf(): void {
            format.size = 40;
            tf.defaultTextFormat = format;
            tf.textColor = 0xFF0000;
            tf.width = 250;
            tf.x = gameAPI.stage.width/2;
            tf.y = gameAPI.stage.height/2 - 2 * tf.height;

            timer.addEventListener(TimerEvent.TIMER, clearTf);
        }

        public function showDamage(text: String): void {
            tf.text = "- " + text;
            gameAPI.stage.addChild(tf);
            timer.start();
        }

        public function clearTf(e: TimerEvent): void {
            gameAPI.stage.removeChild(tf);
        }
    }
}
