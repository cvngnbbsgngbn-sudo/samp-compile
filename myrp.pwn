#include <a_samp>

#define COLOR_WHITE     0xFFFFFFFF
#define COLOR_RED       0xFF3333FF
#define COLOR_GREEN     0x33CC33FF
#define COLOR_YELLOW    0xFFFF00FF
#define COLOR_BLUE      0x3399FFFF
#define COLOR_GREY      0xAAAAAAFF
#define COLOR_PURPLE    0xCC66FFFF

#define SPAWN_X         1759.0
#define SPAWN_Y        -1898.0
#define SPAWN_Z           13.5
#define SPAWN_A            0.0

new PlayerMoney[MAX_PLAYERS];
new PlayerAdmin[MAX_PLAYERS];
new PlayerJob[MAX_PLAYERS];
new PlayerKills[MAX_PLAYERS];
new PlayerDeaths[MAX_PLAYERS];

public main()
{
    print("----------------------------------");
    print("       My RolePlay GameMode       ");
    print("          Loaded Successfully     ");
    print("----------------------------------");
}

public OnGameModeInit()
{
    SetGameModeText("My RolePlay");
    ShowPlayerMarkers(1);
    ShowNameTags(1);
    EnableStuntBonusForAll(0);
    DisableInteriorEnterExits();
    UsePlayerPedAnims();

    AddPlayerClass(
        0,
        SPAWN_X,
        SPAWN_Y,
        SPAWN_Z,
        SPAWN_A,
        0,
        0,
        0,
        0,
        0,
        0,
        0
    );

    return 1;
}

public OnGameModeExit()
{
    return 1;
}

public OnPlayerConnect(playerid)
{
    PlayerMoney[playerid] = 5000;
    PlayerAdmin[playerid] = 0;
    PlayerJob[playerid] = 0;
    PlayerKills[playerid] = 0;
    PlayerDeaths[playerid] = 0;

    SendClientMessage(playerid, COLOR_GREEN,
        "به سرور My RolePlay خوش آمدید.");

    SendClientMessage(playerid, COLOR_YELLOW,
        "برای دیدن دستورها از /help استفاده کنید.");

    return 1;
}

public OnPlayerDisconnect(playerid, reason)
{
    PlayerMoney[playerid] = 0;
    PlayerAdmin[playerid] = 0;
    PlayerJob[playerid] = 0;
    PlayerKills[playerid] = 0;
    PlayerDeaths[playerid] = 0;

    return 1;
}

public OnPlayerRequestClass(playerid, classid)
{
    SetPlayerPos(playerid, SPAWN_X, SPAWN_Y, SPAWN_Z);
    SetPlayerCameraPos(playerid, SPAWN_X + 5.0, SPAWN_Y + 5.0, SPAWN_Z + 3.0);
    SetPlayerCameraLookAt(playerid, SPAWN_X, SPAWN_Y, SPAWN_Z);

    return 1;
}

public OnPlayerRequestSpawn(playerid)
{
    return 1;
}

public OnPlayerSpawn(playerid)
{
    SetPlayerInterior(playerid, 0);
    SetPlayerVirtualWorld(playerid, 0);
    SetPlayerPos(playerid, SPAWN_X, SPAWN_Y, SPAWN_Z);
    SetPlayerFacingAngle(playerid, SPAWN_A);
    SetCameraBehindPlayer(playerid);

    ResetPlayerWeapons(playerid);
    GivePlayerMoney(playerid, PlayerMoney[playerid]);

    SendClientMessage(playerid, COLOR_GREEN,
        "شما با موفقیت وارد شهر شدید.");

    return 1;
}

public OnPlayerDeath(playerid, killerid, reason)
{
    PlayerDeaths[playerid]++;

    if (killerid != INVALID_PLAYER_ID)
    {
        PlayerKills[killerid]++;
    }

    return 1;
}

public OnPlayerText(playerid, text[])
{
    new playerName[MAX_PLAYER_NAME];
    new message[160];

    GetPlayerName(playerid, playerName, sizeof(playerName));

    format(message, sizeof(message),
        "%s می‌گوید: %s",
        playerName,
        text
    );

    SendClientMessageToAll(COLOR_WHITE, message);
    return 0;
}

public OnPlayerCommandText(playerid, cmdtext[])
{
    new playerName[MAX_PLAYER_NAME];
    new message[160];

    if (strcmp(cmdtext, "/help", true) == 0)
    {
        SendClientMessage(playerid, COLOR_YELLOW,
            "----- دستورهای RolePlay -----");

        SendClientMessage(playerid, COLOR_WHITE,
            "/stats - اطلاعات بازیکن");

        SendClientMessage(playerid, COLOR_WHITE,
            "/me - انجام حرکت RolePlay");

        SendClientMessage(playerid, COLOR_WHITE,
            "/do - توضیح وضعیت RolePlay");

        SendClientMessage(playerid, COLOR_WHITE,
            "/job - انتخاب شغل");

        SendClientMessage(playerid, COLOR_WHITE,
            "/spawn - رفتن به محل اسپاون");

        SendClientMessage(playerid, COLOR_WHITE,
            "/kill - خودکشی");

        return 1;
    }

    if (strcmp(cmdtext, "/stats", true) == 0)
    {
        new stats[180];

        GetPlayerName(playerid, playerName, sizeof(playerName));

        format(
            stats,
            sizeof(stats),
            "نام: %s | پول: $%d | کیل: %d | مرگ: %d",
            playerName,
            GetPlayerMoney(playerid),
            PlayerKills[playerid],
            PlayerDeaths[playerid]
        );

        SendClientMessage(playerid, COLOR_GREEN, stats);
        return 1;
    }

    if (strcmp(cmdtext, "/job", true) == 0)
    {
        PlayerJob[playerid] = 1;

        SendClientMessage(playerid, COLOR_GREEN,
            "شغل شما با موفقیت به راننده تاکسی تغییر کرد.");

        return 1;
    }

    if (strcmp(cmdtext, "/spawn", true) == 0)
    {
        SetPlayerInterior(playerid, 0);
        SetPlayerVirtualWorld(playerid, 0);
        SetPlayerPos(playerid, SPAWN_X, SPAWN_Y, SPAWN_Z);
        SetPlayerFacingAngle(playerid, SPAWN_A);

        SendClientMessage(playerid, COLOR_GREEN,
            "به محل اسپاون منتقل شدید.");

        return 1;
    }

    if (strcmp(cmdtext, "/kill", true) == 0)
    {
        SetPlayerHealth(playerid, 0.0);
        return 1;
    }

    if (strcmp(cmdtext, "/me", true) == 0)
    {
        GetPlayerName(playerid, playerName, sizeof(playerName));

        format(
            message,
            sizeof(message),
            "* %s یک حرکت RolePlay انجام می‌دهد.",
            playerName
        );

        SendClientMessageToAll(COLOR_PURPLE, message);
        return 1;
    }

    if (strcmp(cmdtext, "/do", true) == 0)
    {
        GetPlayerName(playerid, playerName, sizeof(playerName));

        format(
            message,
            sizeof(message),
            "* وضعیت اطراف %s عادی است.",
            playerName
        );

        SendClientMessageToAll(COLOR_BLUE, message);
        return 1;
    }

    if (strcmp(cmdtext, "/admin", true) == 0)
    {
        if (PlayerAdmin[playerid] == 0)
        {
            SendClientMessage(playerid, COLOR_RED,
                "شما ادمین نیستید.");

            return 1;
        }

        SendClientMessage(playerid, COLOR_GREEN,
            "پنل مدیریت برای شما فعال است.");

        return 1;
    }

    return 0;
}
