API_VERSION = 'API_v1.0'
MOD_NAME = 'HelloBattle'

try:
    import flash, events, battle, utils
except:
    pass

def logInfo(text):
    utils.logInfo("[{}] {}".format(MOD_NAME, text))

logInfo("Defining Class")

class SelfDamage:
    def __init__(self):
        logInfo("Start Init")
        self.playerShipID = None
        self.modName = MOD_NAME
        events.onBattleShown(self.onBattleShown)
        events.onReceiveShellInfo(self.shellInfo)
        logInfo("End Init")
        
    def shellInfo(self, *args, **kwargs):
        logInfo("ShellInfo")
        if args[0] == self.playerShipID:
            flash.call('flash.showDamage', [str(args[6])])
    
    def onBattleShown(self, *args):
        logInfo("onBattleShown")
        myself = battle.getSelfPlayerInfo()
        self.playerShipID = myself['shipId']

logInfo("Class Declared")
battleMod = SelfDamage()
logInfo("Instanced")