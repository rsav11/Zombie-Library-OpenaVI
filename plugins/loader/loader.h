#pragma once

#define ZOMBIELIBRARY_WIDEN2(x) L##x
#define ZOMBIELIBRARY_WIDEN(x) ZOMBIELIBRARY_WIDEN2(x)
// File name of the system DLL this build stands in for, e.g. L"version.dll".
#define PROXY_FILE_NAME_W ZOMBIELIBRARY_WIDEN(PROXY_FILE_NAME)

// Hooks the game's start-up so the plugins load once its code runs. Called from DllMain.
void AsiLoaderAttach();

// xinput1_4.dll beside larp.exe: uses the GTA VI game folder's "mods" folder (larp/larp_mods.cpp). Called from DllMain.
void ModsAttach();
