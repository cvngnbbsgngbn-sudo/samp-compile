#include <a_samp>

main() {}

public OnGameModeInit()
{
    SetGameModeText("My RP");
    DisableInteriorEnterExits();
    AddPlayerClass(0, 1759.0, -1898.0, 13.5, 0.0, 0, 0, 0, 0, 0, 0);
    return 1;
}

public OnPlayerRequestClass(playerid, classid)
{
    SetSpawnInfo(playerid, 255, 0, 1759.0, -1898.0, 13.5, 0.0, 0, 0, 0, 0, 0, 0);
    SpawnPlayer(playerid);
    return 1;
}

public OnPlayerSpawn(playerid)
{
    SetPlayerInterior(playerid, 0);
    return 1;
}
