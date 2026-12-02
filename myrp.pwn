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

new PlayerAdmin[MAX_PLAYERS];
new PlayerJob[MAX_PLAYERS];
new PlayerKills[MAX_PLAYERS];
new PlayerDeaths[MAX_PLAYERS];
new gZone[3];

main() {}

public OnGameModeInit()
{
    SetGameModeText("My RolePlay");
    DisableInteriorEnterExits();
    AddPlayerClass(0, SPAWN_X, SPAWN_Y, SPAWN_Z, SPAWN_A, 0, 0, 0, 0, 0, 0);

    gZone[0] = GangZoneCreate(2400.0, -1750.0, 2550.0, -1600.0);
    gZone[1] = GangZoneCreate(1950.0, -1850.0, 2200.0, -1700.0);
    gZone[2] = GangZoneCreate(2600.0, -1500.0, 2800.0, -1350.0);
    return 1;
}

public OnPlayerConnect(playerid)
{
    PlayerAdmin[playerid] = 0;
    PlayerJob[playerid] = 0;
    PlayerKills[playerid] = 0;
    PlayerDeaths[playerid] = 0;

    new connName[MAX_PLAYER_NAME];
    GetPlayerName(playerid, connName, sizeof(connName));
    if (strcmp(connName, "Ali_Dragon", false) == 0)
    {
        PlayerAdmin[playerid] = 5;
        SendClientMessage(playerid, COLOR_GREEN, "Welcome back, owner.");
    }

    GangZoneShowForPlayer(playerid, gZone[0], 0x00FF0080);
    GangZoneShowForPlayer(playerid, gZone[1], 0x8000FF80);
    GangZoneShowForPlayer(playerid, gZone[2], 0xFFFF0080);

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

public OnPlayerCommandText(playerid, cmdtext[])
{
    new playerName[MAX_PLAYER_NAME];
    new message[128];

    if (strcmp(cmdtext, "/mm", true) == 0)
    {
        SendClientMessage(playerid, COLOR_WHITE, "Command mm works!");
        return 1;
    }

    if (strcmp(cmdtext, "/help", true) == 0)
    {
        SendClientMessage(playerid, COLOR_YELLOW, "Commands: /help /stats /job /spawn /kill /me /do /admin /owner /mm");
        SendClientMessage(playerid, COLOR_YELLOW, "More: /deagle /players /givemoney <id> <amount> /kick <id> (admin)");
        return 1;
    }

    if (strcmp(cmdtext, "/stats", true) == 0)
    {
        GetPlayerName(playerid, playerName, sizeof(playerName));
        format(message, sizeof(message), "Name: %s | Money: $%d | Kills: %d | Deaths: %d", playerName, GetPlayerMoney(playerid), PlayerKills[playerid], PlayerDeaths[playerid]);
        SendClientMessage(playerid, COLOR_GREEN, message);
        return 1;
    }

    if (strcmp(cmdtext, "/job", true) == 0)
    {
        PlayerJob[playerid] = 1;
        SendClientMessage(playerid, COLOR_GREEN, "Your job is now Taxi Driver.");
        return 1;
    }

    if (strcmp(cmdtext, "/spawn", true) == 0)
    {
        SetPlayerInterior(playerid, 0);
        SetPlayerVirtualWorld(playerid, 0);
        SetPlayerPos(playerid, SPAWN_X, SPAWN_Y, SPAWN_Z);
        SetPlayerFacingAngle(playerid, SPAWN_A);
        SendClientMessage(playerid, COLOR_GREEN, "You were moved to the spawn point.");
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
        format(message, sizeof(message), "* %s does a roleplay action.", playerName);
        SendClientMessageToAll(COLOR_PURPLE, message);
        return 1;
    }

    if (strcmp(cmdtext, "/do", true) == 0)
    {
        GetPlayerName(playerid, playerName, sizeof(playerName));
        format(message, sizeof(message), "* The surroundings of %s look normal.", playerName);
        SendClientMessageToAll(COLOR_BLUE, message);
        return 1;
    }

    if (strcmp(cmdtext, "/admin", true) == 0)
    {
        if (PlayerAdmin[playerid] == 0)
        {
            SendClientMessage(playerid, COLOR_RED, "You are not an admin.");
            return 1;
        }
        SendClientMessage(playerid, COLOR_GREEN, "Admin panel is active for you.");
        return 1;
    }

    if (strcmp(cmdtext, "/owner", true) == 0)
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

    if (strcmp(cmdtext, "/deagle", true) == 0)
    {
        GivePlayerWeapon(playerid, 24, 100);
        SendClientMessage(playerid, COLOR_GREEN, "You received a Desert Eagle.");
        return 1;
    }

    if (strcmp(cmdtext, "/players", true) == 0)
    {
        SendClientMessage(playerid, COLOR_YELLOW, "Online players:");
        for (new i = 0; i < MAX_PLAYERS; i++)
        {
            if (!IsPlayerConnected(i)) continue;
            GetPlayerName(i, playerName, sizeof(playerName));
            format(message, sizeof(message), "ID %d: %s", i, playerName);
            SendClientMessage(playerid, COLOR_WHITE, message);
        }
        return 1;
    }

    if (strcmp(cmdtext, "/kick", true, 5) == 0)
    {
        if (PlayerAdmin[playerid] == 0)
        {
            SendClientMessage(playerid, COLOR_RED, "Only admins can use this command.");
            return 1;
        }
        new targetid = strval(cmdtext[6]);
        if (!IsPlayerConnected(targetid))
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

    if (strcmp(cmdtext, "/givemoney", true, 10) == 0)
    {
        new targetid = strval(cmdtext[11]);
        new sp = strfind(cmdtext, " ", false, 11);
        if (sp == -1)
        {
            SendClientMessage(playerid, COLOR_RED, "Usage: /givemoney <id> <amount>");
            return 1;
        }
        new amount = strval(cmdtext[sp + 1]);
        if (!IsPlayerConnected(targetid) || targetid == playerid || amount <= 0)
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
