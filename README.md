# Frankl 78 — Palomar migration candidate

**NOT READY FOR REGISTRATION.** This is a mechanical first port of the V54 proof
from Lean 4.19.0 to the Palomar template's Lean 4.37.1. No fresh successful build,
Comparator run, or independent kernel verification is claimed.

The advertised result is the union-closed sets conjecture for at most 78 distinct
finite sets, with no bound on their union and with a nonempty member required.
The original theorem is `frankl78_expanded`; Challenge and Solution advertise
the same expanded mathematical statement without project-specific assumptions.
The unrestricted conjecture and any claim of a numerical record are outside scope.

The mechanical import closure comprises 467 original Lean files; the migration
adds module headers, public imports and exposed public sections, and relocates
Check78 to the library. Original proof bodies were retained by the initial conversion; the first compatibility repair removes an obsolete alias, makes a beta-reduction explicit, and exports two enumeration helpers without changing their bodies or the main theorem. Historical
hashes and migration hashes appear in migration-manifest.json. Historical
build records are not evidence for the new toolchain. Older unused experiments
are excluded.

Original author: Kaibo Wang. Code licensed under Apache-2.0 with author approval.
The official Palomar starter project supplied the dependency configuration and
Comparator runner (Apache-2.0): https://github.com/PalomarRegistry/PalomarTemplate.
See formalization.yaml for provenance and cited literature.

Validation in a suitable Linux environment:
```sh
lake exe cache get
lake build
bash scripts/verify-comparator.sh
```
Do not submit a commit until these succeed and metadata is updated. Submit at
https://submit.palomar-registry.org/ only after review of the exact source.
