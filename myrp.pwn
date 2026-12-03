#include <a_samp>

#define COLOR_WHITE   0xFFFFFFFF
#define COLOR_RED     0xFF3333FF
#define COLOR_GREEN   0x33CC33FF
#define COLOR_YELLOW  0xFFFF00FF
#define COLOR_BLUE    0x3399FFFF
#define COLOR_PURPLE  0xCC66FFFF

#define SPAWN_X  1759.0
#define SPAWN_Y  -1898.0
#define SPAWN_Z  13.5
#define SPAWN_A  0.0

#define OWNER_MONEY  1000000
#define NUM_GANGS    5
#define NUM_ZONES    10

#define HQ_INTERIOR  3
#define HQ_X         2496.05
#define HQ_Y         -1695.17
#define HQ_Z         1014.74

#define DIALOG_SKINS 100
#define STATUE_MODEL 3935

new PlayerAdmin[MAX_PLAYERS];
new PlayerJob[MAX_PLAYERS];
new PlayerKills[MAX_PLAYERS];
new PlayerDeaths[MAX_PLAYERS];
new PlayerGang[MAX_PLAYERS];
new PlayerGangLeader[MAX_PLAYERS];
new gZone[10];

new gGangNames[6][16] =
{
    "Civilian", "Grove", "Ballas", "Vagos", "Aztecas", "Rifa"
};

new gGangColors[6] =
{
    0xFFFFFFFF, 0x00CC00FF, 0xBB44FFFF, 0xFFDD00FF, 0x00DDDDFF, 0x5588FFFF
};

new gGangSkins[6][3] =
{
    {0, 0, 0},
    {105, 106, 107},
    {102, 103, 104},
    {108, 109, 110},
    {114, 115, 116},
    {173, 174, 175}
};

new gZoneColors[6] =
{
    0x00000000, 0x00AA0080, 0xAA00FF80, 0xFFDD0080, 0x00DDDD80, 0x3366FF80
};

new Float:gZonePos[10][4] =
{
    {2222.6, -1852.8, 2632.8, -1722.3},
    {1812.6, -1852.8, 2124.6, -1742.3},
    {2056.8, -1210.7, 2185.3, -1126.3},
    {2421.0, -1628.5, 2632.8, -1454.3},
    {2581.7, -1454.3, 2632.8, -1393.4},
    {1692.6, -2179.2, 1812.6, -1842.2},
    {1970.6, -2179.2, 2289.0, -1852.8},
    {2632.8, -1852.8, 2959.3, -1668.1},
    {2703.5, -2126.9, 2959.3, -1852.8},
    {1812.6, -1350.7, 2056.8, -1100.8}
};

new gZoneGang[10] = {1, 2, 2, 3, 3, 4, 4, 5, 5, 1};

stock GetWord(const src[], &idx, dest[], size)
{
    new len = strlen(src);
    new n = 0;
    while (idx < len && src[idx] <= ' ')
    {
        idx++;
    }
    while (idx < len && src[idx] > ' ' && n < size - 1)
    {
        dest[n] = src[idx];
        n++;
        idx++;
    }
    dest[n] = 0;
    return n;
}

stock GetRest(const src[], idx, dest[], size)
{
    new len = strlen(src);
    new n = 0;
    while (idx < len && src[idx] <= ' ')
    {
        idx++;
    }
    while (idx < len && n < size - 1)
    {
        dest[n] = src[idx];
        n++;
        idx++;
    }
    dest[n] = 0;
    return n;
}

stock SetGang(playerid, gang, leader)
{
    PlayerGang[playerid] = gang;
    PlayerGangLeader[playerid] = leader;
    if (gang > 0)
    {
        SetPlayerColor(playerid, gGangColors[gang]);
    }
    else
    {
        SetPlayerColor(playerid, COLOR_WHITE);
    }
    return 1;
}

main() {}

public OnGameModeInit()
{
    SetGameModeText("My RolePlay");
    DisableInteriorEnterExits();
    AddPlayerClass(0, SPAWN_X, SPAWN_Y, SPAWN_Z, SPAWN_A, 0, 0, 0, 0, 0, 0);

    for (new i = 0; i < NUM_ZONES; i++)
    {
        gZone[i] = GangZoneCreate(gZonePos[i][0], gZonePos[i][1], gZonePos[i][2], gZonePos[i][3]);
    }

    // Free motorbikes near the spawn point
    CreateVehicle(521, 1745.0, -1885.0, 13.6, 90.0, -1, -1, 60);
    CreateVehicle(461, 1745.0, -1889.0, 13.6, 90.0, -1, -1, 60);
    CreateVehicle(463, 1745.0, -1893.0, 13.6, 90.0, -1, -1, 60);
    CreateVehicle(468, 1745.0, -1897.0, 13.6, 90.0, -1, -1, 60);
    CreateVehicle(586, 1745.0, -1901.0, 13.6, 90.0, -1, -1, 60);
    CreateVehicle(522, 1745.0, -1905.0, 13.6, 90.0, -1, -1, 60);

    // Statues near the spawn point
    CreateObject(STATUE_MODEL, 1770.0, -1890.0, 13.0, 0.0, 0.0, 0.0);
    CreateObject(STATUE_MODEL, 1770.0, -1900.0, 13.0, 0.0, 0.0, 90.0);
    CreateObject(STATUE_MODEL, 1770.0, -1910.0, 13.0, 0.0, 0.0, 180.0);
    return 1;
}

public OnPlayerConnect(playerid)
{
    PlayerAdmin[playerid] = 0;
    PlayerJob[playerid] = 0;
    PlayerKills[playerid] = 0;
    PlayerDeaths[playerid] = 0;
    PlayerGang[playerid] = 0;
    PlayerGangLeader[playerid] = 0;
    SetPlayerColor(playerid, COLOR_WHITE);

    new connName[MAX_PLAYER_NAME];
    GetPlayerName(playerid, connName, sizeof(connName));
    if (strcmp(connName, "Ali_Dragon", false) == 0)
    {
        PlayerAdmin[playerid] = 5;
        SendClientMessage(playerid, COLOR_GREEN, "Welcome back, owner.");
    }

    for (new i = 0; i < NUM_ZONES; i++)
    {
        GangZoneShowForPlayer(playerid, gZone[i], gZoneColors[gZoneGang[i]]);
    }

    SendClientMessage(playerid, COLOR_YELLOW, "Welcome to My RolePlay server!");
    SendClientMessage(playerid, COLOR_YELLOW, "Type /help to see the commands.");
    return 1;
}

public OnPlayerRequestClass(playerid, classid)
{
    SetSpawnInfo(playerid, 255, 0, SPAWN_X, SPAWN_Y, SPAWN_Z, SPAWN_A, 0, 0, 0, 0, 0, 0);
    SpawnPlayer(playerid);
    return 1;
}

public OnPlayerSpawn(playerid)
{
    SetPlayerInterior(playerid, 0);
    SetPlayerVirtualWorld(playerid, 0);
    if (PlayerAdmin[playerid] >= 5 && GetPlayerMoney(playerid) < OWNER_MONEY)
    {
        GivePlayerMoney(playerid, OWNER_MONEY - GetPlayerMoney(playerid));
    }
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
    new name[MAX_PLAYER_NAME];
    new msg[160];
    GetPlayerName(playerid, name, sizeof(name));

    if (PlayerGang[playerid] > 0)
    {
        format(msg, sizeof(msg), "[%s] %s: %s", gGangNames[PlayerGang[playerid]], name, text);
    }
    else
    {
        format(msg, sizeof(msg), "%s: %s", name, text);
    }
    SendClientMessageToAll(GetPlayerColor(playerid), msg);
    return 0;
}

public OnDialogResponse(playerid, dialogid, response, listitem, inputtext[])
{
    if (dialogid == DIALOG_SKINS)
    {
        if (response && PlayerGang[playerid] > 0 && listitem >= 0 && listitem < 3)
        {
            SetPlayerSkin(playerid, gGangSkins[PlayerGang[playerid]][listitem]);
            SendClientMessage(playerid, COLOR_GREEN, "Outfit changed.");
        }
        return 1;
    }
    return 0;
}

public OnPlayerCommandText(playerid, cmdtext[])
{
    new playerName[MAX_PLAYER_NAME];
    new message[144];
    new cmd[32];
    new idx = 0;
    GetWord(cmdtext, idx, cmd, sizeof(cmd));

    if (strcmp(cmd, "/mm", true) == 0)
    {
        SendClientMessage(playerid, COLOR_WHITE, "Command mm works!");
        return 1;
    }

    if (strcmp(cmd, "/help", true) == 0)
    {
        SendClientMessage(playerid, COLOR_YELLOW, "Commands: /help /stats /job /spawn /kill /me <text> /do <text> /admin /owner /mm");
        SendClientMessage(playerid, COLOR_YELLOW, "More: /deagle /players /givemoney <id> <amount> /gangs /gang /g <text>");
        SendClientMessage(playerid, COLOR_YELLOW, "Gang HQ: /hq /exithq /clothes");
        SendClientMessage(playerid, COLOR_YELLOW, "Admin: /kick <id> /setgang <id> <1-5> /setleader <id> <1-5> /removegang <id>");
        return 1;
    }

    if (strcmp(cmd, "/stats", true) == 0)
    {
        GetPlayerName(playerid, playerName, sizeof(playerName));
        format(message, sizeof(message), "Name: %s | Money: $%d | Kills: %d | Deaths: %d | Gang: %s", playerName, GetPlayerMoney(playerid), PlayerKills[playerid], PlayerDeaths[playerid], gGangNames[PlayerGang[playerid]]);
        SendClientMessage(playerid, COLOR_GREEN, message);
        return 1;
    }

    if (strcmp(cmd, "/job", true) == 0)
    {
        PlayerJob[playerid] = 1;
        SendClientMessage(playerid, COLOR_GREEN, "Your job is now Taxi Driver.");
        return 1;
    }

    if (strcmp(cmd, "/spawn", true) == 0)
    {
        SetPlayerInterior(playerid, 0);
        SetPlayerVirtualWorld(playerid, 0);
        SetPlayerPos(playerid, SPAWN_X, SPAWN_Y, SPAWN_Z);
        SetPlayerFacingAngle(playerid, SPAWN_A);
        SendClientMessage(playerid, COLOR_GREEN, "You were moved to the spawn point.");
        return 1;
    }

    if (strcmp(cmd, "/kill", true) == 0)
    {
        SetPlayerHealth(playerid, 0.0);
        return 1;
    }

    if (strcmp(cmd, "/me", true) == 0)
    {
        new rest[100];
        GetRest(cmdtext, idx, rest, sizeof(rest));
        if (strlen(rest) == 0)
        {
            SendClientMessage(playerid, COLOR_RED, "Usage: /me <action>");
            return 1;
        }
        GetPlayerName(playerid, playerName, sizeof(playerName));
        format(message, sizeof(message), "* %s %s", playerName, rest);
        SendClientMessageToAll(COLOR_PURPLE, message);
        return 1;
    }

    if (strcmp(cmd, "/do", true) == 0)
    {
        new rest[100];
        GetRest(cmdtext, idx, rest, sizeof(rest));
        if (strlen(rest) == 0)
        {
            SendClientMessage(playerid, COLOR_RED, "Usage: /do <description>");
            return 1;
        }
        GetPlayerName(playerid, playerName, sizeof(playerName));
        format(message, sizeof(message), "* %s (%s)", rest, playerName);
        SendClientMessageToAll(COLOR_BLUE, message);
        return 1;
    }

    if (strcmp(cmd, "/admin", true) == 0)
    {
        if (PlayerAdmin[playerid] == 0)
        {
            SendClientMessage(playerid, COLOR_RED, "You are not an admin.");
            return 1;
        }
        SendClientMessage(playerid, COLOR_GREEN, "Admin panel is active for you.");
        return 1;
    }

    if (strcmp(cmd, "/owner", true) == 0)
    {
        if (!IsPlayerAdmin(playerid))
        {
            SendClientMessage(playerid, COLOR_RED, "First login with /rcon login <password>.");
            return 1;
        }
        PlayerAdmin[playerid] = 5;
        SendClientMessage(playerid, COLOR_GREEN, "You are now the server owner.");
        return 1;
    }

    if (strcmp(cmd, "/deagle", true) == 0)
    {
        GivePlayerWeapon(playerid, 24, 100);
        SendClientMessage(playerid, COLOR_GREEN, "You received a Desert Eagle.");
        return 1;
    }

    if (strcmp(cmd, "/players", true) == 0)
    {
        SendClientMessage(playerid, COLOR_YELLOW, "Online players:");
        for (new i = 0; i < MAX_PLAYERS; i++)
        {
            if (!IsPlayerConnected(i)) continue;
            GetPlayerName(i, playerName, sizeof(playerName));
            format(message, sizeof(message), "ID %d: %s [%s]", i, playerName, gGangNames[PlayerGang[i]]);
            SendClientMessage(playerid, COLOR_WHITE, message);
        }
        return 1;
    }

    if (strcmp(cmd, "/kick", true) == 0)
    {
        if (PlayerAdmin[playerid] == 0)
        {
            SendClientMessage(playerid, COLOR_RED, "Only admins can use this command.");
            return 1;
        }
        new w1[16];
        GetWord(cmdtext, idx, w1, sizeof(w1));
        new targetid = strval(w1);
        if (strlen(w1) == 0 || !IsPlayerConnected(targetid))
        {
            SendClientMessage(playerid, COLOR_RED, "Usage: /kick <id>  (see /players)");
            return 1;
        }
        if (targetid == playerid)
        {
            SendClientMessage(playerid, COLOR_RED, "You cannot kick yourself.");
            return 1;
        }
        GetPlayerName(targetid, playerName, sizeof(playerName));
        format(message, sizeof(message), "%s was kicked by an admin.", playerName);
        SendClientMessageToAll(COLOR_RED, message);
        Kick(targetid);
        return 1;
    }

    if (strcmp(cmd, "/givemoney", true) == 0)
    {
        new w1[16];
        new w2[16];
        GetWord(cmdtext, idx, w1, sizeof(w1));
        GetWord(cmdtext, idx, w2, sizeof(w2));
        new targetid = strval(w1);
        new amount = strval(w2);
        if (strlen(w1) == 0 || strlen(w2) == 0 || !IsPlayerConnected(targetid) || targetid == playerid || amount <= 0)
        {
            SendClientMessage(playerid, COLOR_RED, "Usage: /givemoney <id> <amount>  (see /players)");
            return 1;
        }
        if (GetPlayerMoney(playerid) < amount)
        {
            SendClientMessage(playerid, COLOR_RED, "You do not have enough money.");
            return 1;
        }
        GivePlayerMoney(playerid, -amount);
        GivePlayerMoney(targetid, amount);
        GetPlayerName(targetid, playerName, sizeof(playerName));
        format(message, sizeof(message), "You gave $%d to %s.", amount, playerName);
        SendClientMessage(playerid, COLOR_GREEN, message);
        GetPlayerName(playerid, playerName, sizeof(playerName));
        format(message, sizeof(message), "%s gave you $%d.", playerName, amount);
        SendClientMessage(targetid, COLOR_GREEN, message);
        return 1;
    }

    if (strcmp(cmd, "/gangs", true) == 0)
    {
        SendClientMessage(playerid, COLOR_YELLOW, "Gangs (id - name - members):");
        for (new g = 1; g <= NUM_GANGS; g++)
        {
            new count = 0;
            for (new i = 0; i < MAX_PLAYERS; i++)
            {
                if (IsPlayerConnected(i) && PlayerGang[i] == g)
                {
                    count++;
                }
            }
            format(message, sizeof(message), "%d - %s - %d online", g, gGangNames[g], count);
            SendClientMessage(playerid, gGangColors[g], message);
        }
        return 1;
    }

    if (strcmp(cmd, "/gang", true) == 0)
    {
        if (PlayerGang[playerid] == 0)
        {
            SendClientMessage(playerid, COLOR_RED, "You are not in a gang.");
            return 1;
        }
        if (PlayerGangLeader[playerid] == 1)
        {
            format(message, sizeof(message), "You are the leader of %s.", gGangNames[PlayerGang[playerid]]);
        }
        else
        {
            format(message, sizeof(message), "You are a member of %s.", gGangNames[PlayerGang[playerid]]);
        }
        SendClientMessage(playerid, gGangColors[PlayerGang[playerid]], message);
        return 1;
    }

    if (strcmp(cmd, "/g", true) == 0)
    {
        if (PlayerGang[playerid] == 0)
        {
            SendClientMessage(playerid, COLOR_RED, "You are not in a gang.");
            return 1;
        }
        new rest[100];
        GetRest(cmdtext, idx, rest, sizeof(rest));
        if (strlen(rest) == 0)
        {
            SendClientMessage(playerid, COLOR_RED, "Usage: /g <message>");
            return 1;
        }
        GetPlayerName(playerid, playerName, sizeof(playerName));
        if (PlayerGangLeader[playerid] == 1)
        {
            format(message, sizeof(message), "[GANG][Leader] %s: %s", playerName, rest);
        }
        else
        {
            format(message, sizeof(message), "[GANG] %s: %s", playerName, rest);
        }
        for (new i = 0; i < MAX_PLAYERS; i++)
        {
            if (IsPlayerConnected(i) && PlayerGang[i] == PlayerGang[playerid])
            {
                SendClientMessage(i, gGangColors[PlayerGang[playerid]], message);
            }
        }
        return 1;
    }

    if (strcmp(cmd, "/hq", true) == 0)
    {
        if (PlayerGang[playerid] == 0)
        {
            SendClientMessage(playerid, COLOR_RED, "You are not in a gang.");
            return 1;
        }
        SetPlayerInterior(playerid, HQ_INTERIOR);
        SetPlayerVirtualWorld(playerid, PlayerGang[playerid]);
        SetPlayerPos(playerid, HQ_X, HQ_Y, HQ_Z);
        format(message, sizeof(message), "Welcome to the %s HQ. Use /clothes to change outfit and /exithq to leave.", gGangNames[PlayerGang[playerid]]);
        SendClientMessage(playerid, gGangColors[PlayerGang[playerid]], message);
        return 1;
    }

    if (strcmp(cmd, "/exithq", true) == 0)
    {
        if (GetPlayerInterior(playerid) != HQ_INTERIOR)
        {
            SendClientMessage(playerid, COLOR_RED, "You are not inside a gang HQ.");
            return 1;
        }
        SetPlayerInterior(playerid, 0);
        SetPlayerVirtualWorld(playerid, 0);
        SetPlayerPos(playerid, SPAWN_X, SPAWN_Y, SPAWN_Z);
        SetPlayerFacingAngle(playerid, SPAWN_A);
        SendClientMessage(playerid, COLOR_GREEN, "You left the HQ.");
        return 1;
    }

    if (strcmp(cmd, "/clothes", true) == 0)
    {
        if (PlayerGang[playerid] == 0 || GetPlayerInterior(playerid) != HQ_INTERIOR || GetPlayerVirtualWorld(playerid) != PlayerGang[playerid])
        {
            SendClientMessage(playerid, COLOR_RED, "You can only change clothes inside your gang HQ (/hq).");
            return 1;
        }
        ShowPlayerDialog(playerid, DIALOG_SKINS, DIALOG_STYLE_LIST, "Gang Outfits", "Outfit 1\nOutfit 2\nOutfit 3", "Select", "Cancel");
        return 1;
    }

    if (strcmp(cmd, "/setgang", true) == 0 || strcmp(cmd, "/setleader", true) == 0)
    {
        if (PlayerAdmin[playerid] == 0)
        {
            SendClientMessage(playerid, COLOR_RED, "Only admins can use this command.");
            return 1;
        }
        new w1[16];
        new w2[16];
        GetWord(cmdtext, idx, w1, sizeof(w1));
        GetWord(cmdtext, idx, w2, sizeof(w2));
        new targetid = strval(w1);
        new gang = strval(w2);
        if (strlen(w1) == 0 || strlen(w2) == 0 || !IsPlayerConnected(targetid) || gang < 1 || gang > NUM_GANGS)
        {
            SendClientMessage(playerid, COLOR_RED, "Usage: /setgang <id> <1-5> or /setleader <id> <1-5>  (see /gangs)");
            return 1;
        }
        new leader = 0;
        if (strcmp(cmd, "/setleader", true) == 0)
        {
            leader = 1;
        }
        SetGang(targetid, gang, leader);
        GetPlayerName(targetid, playerName, sizeof(playerName));
        if (leader == 1)
        {
            format(message, sizeof(message), "%s is now the leader of %s.", playerName, gGangNames[gang]);
        }
        else
        {
            format(message, sizeof(message), "%s is now a member of %s.", playerName, gGangNames[gang]);
        }
        SendClientMessageToAll(gGangColors[gang], message);
        return 1;
    }

    if (strcmp(cmd, "/removegang", true) == 0)
    {
        if (PlayerAdmin[playerid] == 0)
        {
            SendClientMessage(playerid, COLOR_RED, "Only admins can use this command.");
            return 1;
        }
        new w1[16];
        GetWord(cmdtext, idx, w1, sizeof(w1));
        new targetid = strval(w1);
        if (strlen(w1) == 0 || !IsPlayerConnected(targetid))
        {
            SendClientMessage(playerid, COLOR_RED, "Usage: /removegang <id>  (see /players)");
            return 1;
        }
        SetGang(targetid, 0, 0);
        GetPlayerName(targetid, playerName, sizeof(playerName));
        format(message, sizeof(message), "%s was removed from their gang.", playerName);
        SendClientMessageToAll(COLOR_YELLOW, message);
        return 1;
    }

    return 0;
}

public OnRconLoginAttempt(ip[], password[], success)
{
    if (success)
    {
        new playerIp[16];
        for (new i = 0; i < MAX_PLAYERS; i++)
        {
            if (!IsPlayerConnected(i)) continue;
            GetPlayerIp(i, playerIp, sizeof(playerIp));
            if (strcmp(ip, playerIp) == 0)
            {
                PlayerAdmin[i] = 5;
                SendClientMessage(i, COLOR_GREEN, "You are now the server owner.");
            }
        }
    }
    return 1;
}
