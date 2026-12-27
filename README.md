# nist-fcvs21

An unofficial copy of FCVS 2.1, the FORTRAN Compiler Validation System of
the National Institute of Standards and Technology (NIST), an agency of the
United States Department of Commerce: 192 programs and nine files of data
that test whether a compiler follows FORTRAN 77, the standard X3.9-1978. It
is kept as a fixed set to fetch, as NIST's own address for it answers no
longer. Nothing here is this organization's own work but the few files
named under *What was added*.

This copy is not made, reviewed or endorsed by NIST. The name of this
repository says whose work the suite is, and nothing more: NIST has not
looked at this copy or at any use of it, and nothing here is said in its
name.

## Acknowledgment

These test programs and their data are the work of NIST, which released
them into the public domain under the statement the file `LICENSE` has in
full. No modification or alteration has been made to them here.

## Where it is from

- **Published by NIST** as `fcvs21.tar.Z`, 1,423,425 bytes, dated
  1999-09-27, at `http://www.itl.nist.gov/div897/ctg/suites/fcvs21.tar.Z`,
  from a page of its Information Technology Laboratory. That address
  answers no longer.
- **Taken from the copy the Internet Archive made of that address** on
  2005-12-17, which the file `SOURCE` names in its first line. The `id_`
  after the date in it asks for the bytes as they were kept.
- **The SHA-256 of the archive** is the second line of `SOURCE`.
- **Every file is as it is in the archive, byte for byte**, under the name
  it has there, with its lines ending as they do there. `MANIFEST.tsv` has
  each file's size and SHA-256, to check it by.
- **The tag `as-published`** is the copy as it was first made.

## What is kept

All 201 files of the archive, and nothing left out: 192 programs,
`FM001.FOR` to `FM923.FOR`, and nine files of data, each named as the
program that reads it and ending in `.DAT`. A program with such a file
reads it from its standard input.

- **Each program prints a report of its tests** and how many passed,
  failed, were deleted or want inspection by eye. What a conforming
  compiler's program prints is not in the archive; a compiler is judged by
  the counts and by the tests that ask for inspection.
- **Some programs print a line of 1978 in the head of the report**,
  `FOR OFFICIAL USE ONLY - COPYRIGHT 1978`. It is part of what they print.
  The statement in `LICENSE` is NIST's later word on the suite as it
  published it.

## Forty programs no compiler takes as they are

In the archive every program begins with a line `PROGRAM` and its name, and
an empty line, put before the program as it was. Forty of the programs have
a `PROGRAM` statement of their own as well, and so two of them, which is
not FORTRAN 77: a compiler refuses each of the forty. They are kept here as
the archive has them all the same. They are:

    FM200 FM201 FM202 FM203 FM204 FM205 FM251 FM252 FM253 FM254 FM255
    FM256 FM257 FM300 FM301 FM302 FM306 FM307 FM308 FM311 FM317 FM328
    FM351 FM352 FM401 FM402 FM411 FM413 FM509 FM514 FM517 FM520 FM700
    FM701 FM710 FM711 FM715 FM718 FM719 FM722

Taking the first two lines off each of the forty makes it a program again,
with nothing of it lost. *Patches kept elsewhere* has where that is done.

## Showing that this is so

    sh tools/make.sh --check

fetches the archive from the address `SOURCE` names, refuses it unless its
SHA-256 is the one named there, and sets every file of it against the one
kept here, byte for byte. It names any that differs, and any file that is
in one and not in the other. `sh tools/make.sh` with nothing after it
makes the copy again.

## What was added

- `README.md`, `LICENSE`, `.gitattributes`.
- `SOURCE`, the address of the archive and its SHA-256.
- `tools/make.sh`, which made this copy from the archive and makes it
  again; its heading says how.
- `MANIFEST.tsv`, which the script wrote.

## Patches kept elsewhere

Nothing here is patched: every file is as it was published. Those who run
this copy keep the changes they need as patches of their own, to apply to
a copy of it before a program is built.

- **The patch of the project this copy was made for** is in
  <https://github.com/fortrania/dc-fortrania/tree/main/tools/conformance/patches/nist-fcvs21>,
  a unified diff against this repository's layout, with its reason in its
  first lines.
- **What it does**: it takes the first two lines off each of the forty
  programs named above, and nothing else.
- **It holds lines of NIST's programs and none of anyone else's**, and
  is under the statement in `LICENSE` as they are. Whoever passes on a
  copy with it applied says that the suite was altered, and how, as that
  statement asks.
- **To apply it**, from the root of a copy of this repository:
  `git apply -p1 <the patch>`.

## A faithful copy, with no warranty

- **Everything here but the files named under *What was added* is a copy of
  what NIST published**: each file byte for byte as the archive has it.
  Nothing was changed, added to a file or taken from one.
- **It is provided as it is, without warranty of any kind**, as NIST's
  statement and the file `LICENSE` say. Those who keep this copy wrote
  none of the programs, have not checked them for fitness for any purpose,
  and accept no liability for them or for any use of them.
- **Whose work it is**: the suite is NIST's. A holder of rights in
  anything here who wants it taken out, and a reader who finds something
  that should not be here, may say so in an issue of this repository.

## License

The suite is in the public domain in the United States as a work of its
government, under NIST's statement; see `LICENSE`. The added files are
dedicated to the public domain, by the text in the same file.
