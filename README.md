# mantoc

This is a Bash script that displays the section headers of a man page. When executed with a man page name as an argument, it lists the section headers for that man page.

```
$ mantoc ls
NAME
SYNOPSIS
DESCRIPTION
ENVIRONMENT
EXIT STATUS
EXAMPLES
COMPATIBILITY
LEGACY DESCRIPTION
SEE ALSO
STANDARDS
HISTORY
BUGS
```

The `-s` option also displays subsections.

```
$ mantoc -s ls
NAME
SYNOPSIS
DESCRIPTION
  The Long Format
ENVIRONMENT
EXIT STATUS
EXAMPLES
COMPATIBILITY
LEGACY DESCRIPTION
SEE ALSO
STANDARDS
HISTORY
BUGS
```

The `-j` option displays a list of section headers along with a number, followed by a prompt for a number. Entering the section header number at this prompt will jump to that section of the man page.

```
$ mantoc -j ls
   1 NAME
   2 SYNOPSIS
   3 DESCRIPTION
   4 ENVIRONMENT
   5 EXIT STATUS
   6 EXAMPLES
   7 COMPATIBILITY
   8 LEGACY DESCRIPTION
   9 SEE ALSO
  10 STANDARDS
  11 HISTORY
  12 BUGS
Number: 6
# -> Display the EXAMPLES section of the ls command man page
```

`-s` and `-j` options can be specified at the same time.

## Install

Place the mantoc file in a directory included in the PATH environment variable and give it execution permission.
