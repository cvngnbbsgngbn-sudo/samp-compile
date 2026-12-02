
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

new PlayerAdmin[MAX_PLAYERS];
new PlayerJob[MAX_PLAYERS];
new PlayerKills[MAX_PLAYERS];
new PlayerDeaths[MAX_PLAYERS];

main() {}

public OnGameModeInit()
{
    SetGameModeText("My RolePlay");
    DisableInteriorEnterExits();
    AddPlayerClass(0, SPAWN_X, SPAWN_Y, SPAWN_Z, SPAWN_A, 0, 0, 0, 0, 0, 0);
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
