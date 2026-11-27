==================================================
                H A Z A R D   N U K E R
==================================================

WHAT THIS IS
------------
A Python CLI for Discord webhooks and user/bot tokens.
Webhook mode floods a single channel. Token mode gives
you nuke, ban-all, kick-all, leave, account info, and
channel blast.

REQUIREMENTS
------------
1. Python 3.10 or newer.
   Download from https://www.python.org/downloads/
   IMPORTANT: on the first installer screen, tick
   "Add python.exe to PATH" before clicking Install.

   Verify it worked - open Command Prompt and run:
       python --version

   If that prints a version number, you are set.
   If it says "not recognized", reinstall Python and
   enable the PATH checkbox.

HOW TO RUN
----------
1. Put start.bat, nuker.py and this README in the same folder.
2. Double-click start.bat.

   The batch file will:
     - check that Python is installed
     - upgrade pip and install requests
     - launch nuker.py

   You do not need to install anything by hand.

   Prefer the terminal? Run these two commands instead:
       pip install requests
       python nuker.py

USING THE TOOL
--------------
Startup asks which access vector you want:

  [1] Use Webhook
      Paste a webhook URL. Options are info, spam, delete.
      A webhook is locked to one channel - it cannot touch
      anything else in the server.

  [2] Use Token (User/Bot)
      Paste a token, then a server ID. Bot tokens are
      detected automatically, no "Bot " prefix needed.
      Options are nuke, ban all, kick all, leave,
      token info, and blast channels.

Optional config file - create config.json next to the
script to skip the guild ID prompt:

    { "guild_id": "123456789012345678" }

TOKEN SAFETY
------------
Never share your token. Anyone holding it is you.
Do not paste tokens into sites or tools you do not trust.
Use a throwaway account if you plan to run destructive
options - Discord flags bulk delete and mass message
activity fast.

WARNING
-------
RUN AT YOUR OWN RISK.

This tool deletes channels, deletes roles, bans and kicks
members, and sends bulk messages. Those actions are
irreversible. Rate limits will not protect you from
yourself.

By running this you accept full responsibility for what
it does to any account or server you point it at.
Only use it on accounts and servers you own or have
explicit permission to modify.

==================================================
