This will add a few commands to the Windows Explorer menu when right-clicking on .usd, .usda and .usdc files with the Universal Scene Description format.

Instructions:
-------------
1) This folder should be placed somewhere and left alone: Its files are called when the right-click commands are executed
1) Open commands/setupusd.bat with a text editor and edit base_path and python_base to match the USD and Python binaries you want to use
2) Double-click generate_registry_file.bat to produce a generated_registry_file.reg
2) Double-click generated_registry_file.reg to setup the right-click options. Click "Yes" on the dialog.

That should be it: Try right-clicking a .usd file now: You should see a USD submenu with a few options inside.

You can re-run generate_registry_file.bat and generated_registry_file.reg any time you move this folder. The scripts will overwrite the same previous values.

Just tweak commands/setupusd.bat whenever you update your USD or Python installations.

In case you missed it, commands/setupusd.bat has a couple commented out lines you can uncomment if you need to debug something or check an error message, as otherwise the command prompt window will close immediately.

TODO:
-------------
- Uninstallation script (currently you have to just manually remove the registry entries)
