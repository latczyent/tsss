Config.AdminCommands = {
    --[[ Játékosokkal kapcsolatos Parancsok ]]
    ['freecam'] = {
        help = 'Freecam',
        usage = '/freecam',
        category = 'player',
        groups = {
            ['owner'] = { ['needDuty'] = false },
        }
    },
    ['spectate'] = {
        help = 'Játékos megfigyelése',
        usage = '/spectate [ID]',
        category = 'player',
        groups = {
            ['owner'] = { ['needDuty'] = false },
            ['foadmin'] = { ['needDuty'] = true },
            ['sadmin'] = { ['needDuty'] = true },
            ['admin4'] = { ['needDuty'] = true },
            ['admin3'] = { ['needDuty'] = true },
            ['admin2'] = { ['needDuty'] = true },
            ['administrator'] = { ['needDuty'] = true },
            ['adminseged'] = { ['needDuty'] = true },

        }
    },

    ['pm'] = {
        help = 'Tx-es Privát üzenet küldése játékosnak',
        usage = '/pm [ID] [üzenet]',
        category = 'player',
        groups = {
            ['owner'] = { ['needDuty'] = false },
            ['foadmin'] = { ['needDuty'] = true },
            ['sadmin'] = { ['needDuty'] = true },
            ['admin4'] = { ['needDuty'] = true },
            ['admin3'] = { ['needDuty'] = true },
            ['admin2'] = { ['needDuty'] = true },
            ['administrator'] = { ['needDuty'] = true },
            ['adminseged'] = { ['needDuty'] = true },

        }
    },
    ['txf'] = {
        help = 'Tx-es szerver üzenet küldése',
        usage = '/txf [üzenet]',
        category = 'player',
        groups = {
            ['owner'] = { ['needDuty'] = false },
            ['foadmin'] = { ['needDuty'] = true },
            ['sadmin'] = { ['needDuty'] = true },
            ['admin4'] = { ['needDuty'] = true },
            ['admin3'] = { ['needDuty'] = true },
            ['admin2'] = { ['needDuty'] = true },
            ['administrator'] = { ['needDuty'] = true },

        }
    },
    ['adminteto'] = {
        help = 'Admintető-re tpzés',
        usage = '/adminteto',
        category = 'server',
        groups = {
            ['owner'] = { ['needDuty'] = false },
            ['foadmin'] = { ['needDuty'] = true },
            ['sadmin'] = { ['needDuty'] = true },
            ['admin4'] = { ['needDuty'] = true },
            ['admin3'] = { ['needDuty'] = true },
            ['admin2'] = { ['needDuty'] = true },
            ['administrator'] = { ['needDuty'] = true },
            ['adminseged'] = { ['needDuty'] = true },

        }
    },
    ['clearszoges'] = {
        help = 'Törlöd az összes szögesdrótot a földről',
        usage = '/clearszoges',
        category = 'server',
        groups = {
            ['owner'] = { ['needDuty'] = false },
            ['foadmin'] = { ['needDuty'] = true },
            ['sadmin'] = { ['needDuty'] = true },
            ['admin4'] = { ['needDuty'] = true },
            ['admin3'] = { ['needDuty'] = true },
            ['admin2'] = { ['needDuty'] = true },
            ['administrator'] = { ['needDuty'] = true },
           -- ['adminseged'] = { ['needDuty'] = false },
        }
    },
    ['debugcar'] = {
        help = 'Bele tpzel a járműbe',
        usage = '/debugcar',
        category = 'vehicle',
        groups = {
            ['owner'] = { ['needDuty'] = false },
            ['foadmin'] = { ['needDuty'] = true },
            ['sadmin'] = { ['needDuty'] = true },
            ['admin4'] = { ['needDuty'] = true },
            ['admin3'] = { ['needDuty'] = true },
            ['admin2'] = { ['needDuty'] = true },
            ['administrator'] = { ['needDuty'] = true },
            ['adminseged'] = { ['needDuty'] = true },
        }
    },
    ['heal'] = {
        help = 'Életerő feltöltése',
        usage = '/heal [ID]',
        category = 'player',
         groups = {
            ['owner'] = { ['needDuty'] = false },
            ['foadmin'] = { ['needDuty'] = true },
            ['sadmin'] = { ['needDuty'] = true },
            ['admin4'] = { ['needDuty'] = true },
            ['admin3'] = { ['needDuty'] = true },
            ['admin2'] = { ['needDuty'] = true },
            ['administrator'] = { ['needDuty'] = true },
            ['adminseged'] = { ['needDuty'] = true },

        }
    },

    ['warn'] = {
        help = 'Figyelmeztetés küldése játékosnak',
        usage = '/warn [ID] [Indok]',
        category = 'player',
         groups = {
            ['owner'] = { ['needDuty'] = false },
            ['foadmin'] = { ['needDuty'] = true },
            ['sadmin'] = { ['needDuty'] = true },
            ['admin4'] = { ['needDuty'] = true },
            ['admin3'] = { ['needDuty'] = true },
            ['admin2'] = { ['needDuty'] = true },
            ['administrator'] = { ['needDuty'] = true },

        }
    },

    ['setdimarea'] = {
        help = 'Setdimarea',
        usage = '/setdimarea [ID] [Dimension] [Radius]',
        category = 'player',
         groups = {
            ['owner'] = { ['needDuty'] = false },

        }
    },
    ['deletewarn'] = {
        help = 'Figyelmeztetés törlése játékostól',
        usage = '/deletewarn [ID] [WarnID]',
        category = 'player',
         groups = {
            ['owner'] = { ['needDuty'] = false },
            ['foadmin'] = { ['needDuty'] = true },
            ['sadmin'] = { ['needDuty'] = true },

        }
    },
    ['deletecomservhistory'] = {
        help = 'Közmunkás szankció törlése játékostól',
        usage = '/deletecomservhistory [ID] [ComservID]',
        category = 'player',
         groups = {
            ['owner'] = { ['needDuty'] = false },
            ['foadmin'] = { ['needDuty'] = true },
            ['sadmin'] = { ['needDuty'] = true },

        }
    },
    ['armor'] = {
        help = 'Pajzs feltöltése',
        usage = '/armor [ID]',
        category = 'player',
        groups = {
            ['owner'] = { ['needDuty'] = false },
            ['foadmin'] = { ['needDuty'] = true },
            ['sadmin'] = { ['needDuty'] = true },
            ['admin4'] = { ['needDuty'] = true },
            ['admin3'] = { ['needDuty'] = true },
            ['admin2'] = { ['needDuty'] = true },
            ['administrator'] = { ['needDuty'] = true },
        }
    },
    ['kill'] = {
        help = 'Játékos megölése',
        usage = '/kill [ID]',
        category = 'player',
        groups = {
            ['owner'] = { ['needDuty'] = false },
            ['foadmin'] = { ['needDuty'] = true },
            ['sadmin'] = { ['needDuty'] = true },
            ['admin4'] = { ['needDuty'] = true },
            ['admin3'] = { ['needDuty'] = true },
            ['admin2'] = { ['needDuty'] = true },
            ['administrator'] = { ['needDuty'] = true },
        }
    },
    ['revive'] = {
        help = 'Játékos feltámasztása',
        usage = '/revive [ID]',
        category = 'player',
        groups = {
            ['owner'] = { ['needDuty'] = false },
            ['foadmin'] = { ['needDuty'] = true },
            ['sadmin'] = { ['needDuty'] = true },
            ['admin4'] = { ['needDuty'] = true },
            ['admin3'] = { ['needDuty'] = true },
            ['admin2'] = { ['needDuty'] = true },
            ['administrator'] = { ['needDuty'] = true },
            ['adminseged'] = { ['needDuty'] = true },
        }
    },
    ['freeze'] = {
        help = 'Játékos lefagyasztása',
        usage = '/freeze [ID]',
        category = 'player',
        groups = {
            ['owner'] = { ['needDuty'] = false },
            ['foadmin'] = { ['needDuty'] = true },
            ['sadmin'] = { ['needDuty'] = true },
            ['admin4'] = { ['needDuty'] = true },
            ['admin3'] = { ['needDuty'] = true },
            ['admin2'] = { ['needDuty'] = true },
            ['administrator'] = { ['needDuty'] = true },
        }
    },
    ['unfreeze'] = {
        help = 'Fagyasztás levétele játékosról',
        usage = '/unfreeze [ID]',
        category = 'player',
        groups = {
            ['owner'] = { ['needDuty'] = false },
            ['foadmin'] = { ['needDuty'] = true },
            ['sadmin'] = { ['needDuty'] = true },
            ['admin4'] = { ['needDuty'] = true },
            ['admin3'] = { ['needDuty'] = true },
            ['admin2'] = { ['needDuty'] = true },
            ['administrator'] = { ['needDuty'] = true },
        }
    },
    ['noclip'] = {
        help = 'Noclip',
        usage = '/noclip',
        category = 'moderation',
        groups = {
            ['owner'] = { ['needDuty'] = false },
            ['foadmin'] = { ['needDuty'] = true },
            ['sadmin'] = { ['needDuty'] = true },
            ['admin4'] = { ['needDuty'] = true },
            ['admin3'] = { ['needDuty'] = true },
            ['admin2'] = { ['needDuty'] = true },
            ['administrator'] = { ['needDuty'] = true },
            ['adminseged'] = { ['needDuty'] = true },
        }
    },
    ['goto'] = {
        help = 'Teleportálás játékoshoz',
        usage = '/goto [ID]',
        category = 'player',
        groups = {
            ['owner'] = { ['needDuty'] = false },
            ['foadmin'] = { ['needDuty'] = true },
            ['sadmin'] = { ['needDuty'] = true },
            ['admin4'] = { ['needDuty'] = true },
            ['admin3'] = { ['needDuty'] = true },
            ['admin2'] = { ['needDuty'] = true },
            ['administrator'] = { ['needDuty'] = true },
            ['adminseged'] = { ['needDuty'] = true },
        }
    },
    ['bring'] = {
        help = 'Játékos magadhoz teleportálása',
        category = 'player',
        usage = '/bring [ID]',
        groups = {
            ['owner'] = { ['needDuty'] = false },
            ['foadmin'] = { ['needDuty'] = true },
            ['sadmin'] = { ['needDuty'] = true },
            ['admin4'] = { ['needDuty'] = true },
            ['admin3'] = { ['needDuty'] = true },
            ['admin2'] = { ['needDuty'] = true },
            ['administrator'] = { ['needDuty'] = true },
            ['adminseged'] = { ['needDuty'] = true },
        }
    },
    ['back'] = {
        help = 'Visszateleportálás az előző helyre (Saját magad vagy játékost)',
        category = 'player',
        usage = '/back [ID]',
        groups = {
            ['owner'] = { ['needDuty'] = false },
            ['foadmin'] = { ['needDuty'] = true },
            ['sadmin'] = { ['needDuty'] = true },
            ['admin4'] = { ['needDuty'] = true },
            ['admin3'] = { ['needDuty'] = true },
            ['admin2'] = { ['needDuty'] = true },
            ['administrator'] = { ['needDuty'] = true },
            ['adminseged'] = { ['needDuty'] = true },
        }
    },
    ['setjob'] = {
        help = 'Játékos munkájának beállítása',
        category = 'player',
        usage = '/setjob [ID] [munka] [fokozat]',
        groups = {
            ['owner'] = { ['needDuty'] = false },
            ['foadmin'] = { ['needDuty'] = true },
            ['sadmin'] = { ['needDuty'] = true },
            ['admin4'] = { ['needDuty'] = true },
            ['admin3'] = { ['needDuty'] = true },
           -- ['admin2'] = { ['needDuty'] = true },
            -- ['administrator'] = { ['needDuty'] = true },
        }
    },


    ['kickplayer'] = {
        help = 'Játékos kirúgása a szerverről',
        category = 'moderation',
        usage = '/kickplayer [ID] [Indok]',
        groups = {
            ['owner'] = { ['needDuty'] = false },
            ['foadmin'] = { ['needDuty'] = true },
            ['sadmin'] = { ['needDuty'] = true },
            ['admin4'] = { ['needDuty'] = true },
            ['admin3'] = { ['needDuty'] = true },
            ['admin2'] = { ['needDuty'] = true },
            -- ['administrator'] = { ['needDuty'] = true },
        }
    },
    ['addMoney'] = {
        help = 'Pénz hozzáadása játékoshoz',
        category = 'player',
        usage = '/addMoney [ID] [account] [mennyiség]',
        groups = {
            ['owner'] = { ['needDuty'] = false },
            ['foadmin'] = { ['needDuty'] = true },
            ['sadmin'] = { ['needDuty'] = true },
        --     ['admin4'] = { ['needDuty'] = true },
        --     ['admin3'] = { ['needDuty'] = true },
        --     ['admin2'] = { ['needDuty'] = true },
        --     ['administrator'] = { ['needDuty'] = true },
         }
    },
    ['giveitem'] = {
        help = 'Tárgy adása játékosnak',
        category = 'player',
        usage = '/giveitem [ID] [itemnév] [mennyiség]',
        groups = {
            ['owner'] = { ['needDuty'] = false },
            ['foadmin'] = { ['needDuty'] = true },
            ['sadmin'] = { ['needDuty'] = true },
            ['admin4'] = { ['needDuty'] = true },
            -- ['admin3'] = { ['needDuty'] = true },
            -- ['admin2'] = { ['needDuty'] = true },
            -- ['administrator'] = { ['needDuty'] = true },
        }
    },
    ['clearinv'] = {
        help = 'TELJES inventory törlése',
        category = 'player',
        usage = '/clearinv [ID]',
        groups = {
            ['owner'] = { ['needDuty'] = false },
            -- ['foadmin'] = { ['needDuty'] = true },
            -- ['sadmin'] = { ['needDuty'] = true },
            -- ['admin4'] = { ['needDuty'] = true },
            -- ['admin3'] = { ['needDuty'] = true },
            -- ['admin2'] = { ['needDuty'] = true },
            -- ['administrator'] = { ['needDuty'] = true },
        }
    },
    ['setMoney'] = {
        help = 'Játékos pénzének beállítása',
        category = 'player',
        usage = '/setMoney [ID] [account] [mennyiség]',
        groups = {
            ['owner'] = { ['needDuty'] = false },
            ['foadmin'] = { ['needDuty'] = true },
           -- ['sadmin'] = { ['needDuty'] = true },
            -- ['admin4'] = { ['needDuty'] = true },
            -- ['admin3'] = { ['needDuty'] = true },
            -- ['admin2'] = { ['needDuty'] = true },
            -- ['administrator'] = { ['needDuty'] = true },
        }
    },
    ['removeMoney'] = {
        help = 'Pénz eltávolítása játékostól',
        category = 'player',
        usage = '/removeMoney [ID] [account] [mennyiség]',
        groups = {
            ['owner'] = { ['needDuty'] = false },
            ['foadmin'] = { ['needDuty'] = true },
            -- ['sadmin'] = { ['needDuty'] = true },
            -- ['admin4'] = { ['needDuty'] = true },
            -- ['admin3'] = { ['needDuty'] = true },
            -- ['admin2'] = { ['needDuty'] = true },
            -- ['administrator'] = { ['needDuty'] = true },
        }
    },
    ['setgroup'] = {
        help = 'Játékos csoportjának beállítása',
        category = 'player',
        usage = '/setgroup [ID] [csoport]',
        groups = {
            ['owner'] = { ['needDuty'] = false },
            -- ['foadmin'] = { ['needDuty'] = true },

        }
    },
    ['setdim'] = {
        help = 'Dimenzió beállítása',
        category = 'player',
        usage = '/setdim [dimenzió]',
        groups = {
            ['owner'] = { ['needDuty'] = false },
            ['foadmin'] = { ['needDuty'] = true },
            ['sadmin'] = { ['needDuty'] = true },
            ['admin4'] = { ['needDuty'] = true },
            ['admin3'] = { ['needDuty'] = true },
            ['admin2'] = { ['needDuty'] = true },
            ['administrator'] = { ['needDuty'] = true },
         --   ['adminseged'] = { ['needDuty'] = true },

        }
    },
    ['gdt'] = {
        help = 'Staff Duty lekérdezése',
        category = 'server',
        usage = '/gdt [identifier]',
        groups = {
            ['owner'] = { ['needDuty'] = false },
            -- ['foadmin'] = { ['needDuty'] = true },
            -- ['sadmin'] = { ['needDuty'] = true },
            -- ['admin4'] = { ['needDuty'] = true },
            -- ['admin3'] = { ['needDuty'] = true },
            -- ['admin2'] = { ['needDuty'] = true },
            -- ['administrator'] = { ['needDuty'] = true },
        }
    },
    ['gotodim'] = {
        help = 'Adott player dimenziójába TP',
        category = 'player',
        usage = '/gotodim [playerId]',
        groups = {
            ['owner'] = { ['needDuty'] = false },
            ['foadmin'] = { ['needDuty'] = true },
            ['sadmin'] = { ['needDuty'] = true },
            ['admin4'] = { ['needDuty'] = true },
            ['admin3'] = { ['needDuty'] = true },
            ['admin2'] = { ['needDuty'] = true },
            ['administrator'] = { ['needDuty'] = true },
        }
    },
    ['dimback'] = {
        help = 'Alap dimenzióba TP',
        category = 'player',
        usage = '/dimback',
        groups = {
            ['owner'] = { ['needDuty'] = false },
            ['foadmin'] = { ['needDuty'] = true },
            ['sadmin'] = { ['needDuty'] = true },
            ['admin4'] = { ['needDuty'] = true },
            ['admin3'] = { ['needDuty'] = true },
            ['admin2'] = { ['needDuty'] = true },
            ['administrator'] = { ['needDuty'] = true },
        }
    },
    --[[ Járművel kapcsolatos Parancsok ]]
    ['car'] = {
        help = 'Jármű spawnolása',
        category = 'vehicle',
        usage = '/car [model]',

        groups = {
            ['owner'] = { ['needDuty'] = false },
            ['foadmin'] = { ['needDuty'] = true },
            ['sadmin'] = { ['needDuty'] = true },
            ['admin4'] = { ['needDuty'] = true },
            ['admin3'] = { ['needDuty'] = true },
            ['admin2'] = { ['needDuty'] = true },
            ['administrator'] = { ['needDuty'] = true },
        }
    },
    ['spawncarplate'] = {
        help = 'Jármű spawnolása rendszám alapján',
        usage = '/spawncarplate [rendszám]',
        category = 'vehicle',
        groups = {
            ['owner'] = { ['needDuty'] = false },
            ['foadmin'] = { ['needDuty'] = true },
            ['sadmin'] = { ['needDuty'] = true },
        }
    },
    ['fix'] = {
        help = 'Jármű megjavítása',
        category = 'vehicle',
        usage = '/fix [ID]',

        groups = {
            ['owner'] = { ['needDuty'] = false },
            ['foadmin'] = { ['needDuty'] = true },
            ['sadmin'] = { ['needDuty'] = true },
            ['admin4'] = { ['needDuty'] = true },
            ['admin3'] = { ['needDuty'] = true },
            ['admin2'] = { ['needDuty'] = true },
            ['administrator'] = { ['needDuty'] = true },
            ['adminseged'] = { ['needDuty'] = true },
        }
    },
    ['delveh'] = {
        help = 'Jármű törlése',
        category = 'vehicle',
        usage = '/dv [radius]',
        groups = {
            ['owner'] = { ['needDuty'] = false },
            ['foadmin'] = { ['needDuty'] = true },
            ['sadmin'] = { ['needDuty'] = true },
            ['admin4'] = { ['needDuty'] = true },
            ['admin3'] = { ['needDuty'] = true },
            ['admin2'] = { ['needDuty'] = true },
            ['administrator'] = { ['needDuty'] = true },
           -- ['adminseged'] = { ['needDuty'] = true },
        }
    },

    --[[ Szerverrel kapcsolatos Parancsok  ]]
    ['tpm'] = {
        help = 'Kijelölt helyre teleportálás',
        category = 'server',
        usage = '/tpm',
        groups = {
            ['owner'] = { ['needDuty'] = false },
            ['foadmin'] = { ['needDuty'] = true },
            ['sadmin'] = { ['needDuty'] = true },
            ['admin4'] = { ['needDuty'] = true },
            ['admin3'] = { ['needDuty'] = true },
            ['admin2'] = { ['needDuty'] = true },
            ['administrator'] = { ['needDuty'] = true },
            ['adminseged'] = { ['needDuty'] = true },
        }
    },

    ['tp'] = {
        help = 'Kordinátára teleportálás',
        category = 'server',
        usage = '/tp [x] [y] [z]',
        groups = {
            ['owner'] = { ['needDuty'] = false },
            ['foadmin'] = { ['needDuty'] = true },
            ['sadmin'] = { ['needDuty'] = true },
            ['admin4'] = { ['needDuty'] = true },
            ['admin3'] = { ['needDuty'] = true },
            ['admin2'] = { ['needDuty'] = true },
            ['administrator'] = { ['needDuty'] = true },
            ['adminseged'] = { ['needDuty'] = true },
        }
    },
    ['log'] = {
        help = 'Log bekapcsolása/kikapcsolása',
        category = 'server',
        usage = '/log',
        groups = {
            ['owner'] = { ['needDuty'] = false },
            ['foadmin'] = { ['needDuty'] = true },
            ['sadmin'] = { ['needDuty'] = true },
            ['admin4'] = { ['needDuty'] = true },
            ['admin3'] = { ['needDuty'] = true },
            ['admin2'] = { ['needDuty'] = true },
            ['administrator'] = { ['needDuty'] = true },
        }
    },
    ['refreshjobs'] = {
        help = 'SQL munkák frissítése',
        category = 'server',
        usage = '/refreshJobs',
        groups = {
            ['owner'] = { ['needDuty'] = false },
            -- ['foadmin'] = { ['needDuty'] = true },
            -- ['sadmin'] = { ['needDuty'] = true },
            -- ['admin4'] = { ['needDuty'] = true },
            -- ['admin3'] = { ['needDuty'] = true },
            -- ['admin2'] = { ['needDuty'] = true },
            -- ['administrator'] = { ['needDuty'] = true },
        }
    },
    ['chatclear'] = {
        help = 'Chat törlése',
        usage = '/chatclear',
        category = 'server',
        groups = {
            ['owner'] = { ['needDuty'] = false },
            ['foadmin'] = { ['needDuty'] = true },
            ['sadmin'] = { ['needDuty'] = true },
            ['admin4'] = { ['needDuty'] = true },
            ['admin3'] = { ['needDuty'] = true },
            ['admin2'] = { ['needDuty'] = true },
            ['administrator'] = { ['needDuty'] = true },
        }
    },
    ['toglog'] = {
        help = 'AdminLog BE/KI',
        usage = '/toglog',
        category = 'server',
        groups = {
            ['owner'] = { ['needDuty'] = false },
            ['foadmin'] = { ['needDuty'] = true },
            ['sadmin'] = { ['needDuty'] = true },
            ['admin4'] = { ['needDuty'] = true },
            ['admin3'] = { ['needDuty'] = true },
            ['admin2'] = { ['needDuty'] = true },
            ['administrator'] = { ['needDuty'] = true },
        }
    },
    ['changename'] = {
        help = 'Névváltoztatás',
        usage = '/changename ID [új név]',
        category = 'player',
        groups = {
            ['owner'] = { ['needDuty'] = false },
            ['foadmin'] = { ['needDuty'] = true },
            ['sadmin'] = { ['needDuty'] = true },
            ['admin4'] = { ['needDuty'] = true },
            ['admin3'] = { ['needDuty'] = true },
            ['admin2'] = { ['needDuty'] = true },
        }
    },
}
