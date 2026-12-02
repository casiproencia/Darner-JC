Darner-JC Windows x64

Source: https://codefloe.com/TrustNo1/Darner
Fork: https://github.com/casiproencia/Darner-JC
Original authors and licences: see LICENSE and CREDITS.md.

Extract the ZIP to a folder outside the game and run Play-Darner-JC.cmd.
It uses D:\GTA VI v1.0.2.1\game_scarlett_master.exe and a separate cache
under C:\Darner-JC-Cache. Edit the launcher if your path differs.

DLSS Super Resolution starts in Quality mode. AMD FSR 3 frame generation
is available in the F1 menu but initially off. Ray tracing initially off.
The first launch downloads NVIDIA and AMD DLLs from their owners. Their
licences are downloaded with them; these DLLs cannot be redistributed here.
No game files are included. Windows 11 normally supplies Direct3D 12;
if needed, run darner.exe get-d3d12 to fetch Microsoft's Agility SDK.

Original build: upstream source, standard release flags.
JC build: same source, RUSTFLAGS=-C target-cpu=znver3 for Ryzen 5000.
The JC binary may not run on older CPUs. Compare both on the same PC and
settings. Neither build has been tested with your game or GPU by CI.
