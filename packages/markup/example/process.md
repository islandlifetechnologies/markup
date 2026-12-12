## Help
<!-- markup:process

command: dart
args:
  - bin/markup.dart
  - --help
working-directory: ${PWD}

/-->
<!-- markup:output -->
markup 1.1.0

-c, --config     Configuration file for markup to use.
-i, --include    The search glob to find the file or files to modify.
-l, --log        Log level to use.
                 [ALL, FINEST, FINER, FINE, CONFIG, INFO, WARNING, SEVERE, SHOUT, OFF]
-o, --output     If set, all results will be written to this path and it's sub paths.
    --dry-run    Perform a dry run, print all the logs, but do not write any Markdown files.
    --help       Display this message.
    --version    Display version information.
<!-- /markup:output -->

## Version
<!-- markup:process

command: dart
args:
  - bin/markup.dart
  - --version
output:
  fence-type: bash
working-directory: ../

/-->
<!-- markup:output -->
```bash
markup 1.1.0
```
<!-- /markup:output -->
