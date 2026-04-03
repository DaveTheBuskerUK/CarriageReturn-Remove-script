# CarriageReturn-Remove-script

Bash script to remove DOS type carriage return characters from a file via the CLI

While helping a friend with some bash script testing we ran into a problem where something in their workflow was adding DOS style Carriage Return codes to the line endings.
Having sorted out a couple of bash one liners to check for the ^M code and remove it from a script I decided to create a new script that can be used to check and remove them.
This is the initial draft, it works in my testing but over time I plan to expand on it.

Currently to run the script you supply 2 arguments on the command line.

  **-b** This is for batch mode, in this mode there is no user interaction, the plan is that this can be used in a wrapper script or for one liner to automate running through a batch of files.
Other switches may be added over time.

  **filename** The name of the file to process, during the script this will be renamed a temporary filename and the output file produced with the original name, then the temporary file will be removed.
I have added a number of tests for poor input but please let me know any ways you find to break it so I can add more as needed.

So the usual command would be :-

`/path/to/_CR_Kill.sh -b filename`

