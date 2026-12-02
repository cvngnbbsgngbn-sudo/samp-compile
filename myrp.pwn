public OnPlayerCommandText(playerid, cmdtext[])
{
    if (!strcmp(cmdtext, "/mm", true))
    {
        SendClientMessage(playerid, 0xFFFFFFFF, "Salam! Command mm works.");
        return 1;
    }
    return 0;
}
