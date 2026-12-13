# π-Base completion, second checkpoint

At `798427b36` the catalogue maps 225 of 227 spaces and 224 of 251 properties
of snapshot `3e5220e8b1f35e3e48556b3ed31d2871dbfcec48`. The two outstanding
constructions are S172 (Kannan–Rajagopalan–Hart) and S197 (Rudin’s
nonmetrizable manifold). Of the six explicit assertions for the Peng–Wu
group, four now have proofs. Hereditary Lindelöfness and the failure of
the ω-Lindelöf property remain to be formalised.

| Audit category | Explicit | With π-Base deductions |
| --- | ---: | ---: |
| Matching proofs | 1,607 | 40,817 |
| Conditional matches | 20 | 520 |
| Missing space | 8 | 384 |
| Missing property on a mapped space | 142 | 5,743 |
| Mapped, proof outstanding | 367 | 7,035 |
| Opposite value proved | 2 | 3 |
| Total | 2,146 | 54,502 |

Run `python -m topology_by_example.pibase_coverage --json` and repeat
with `--deduced` for the second column. The disagreements are unchanged
from [the first checkpoint](batch-1.md). The catalogue keeps the source
snapshot intact and records the verified truth values separately.

## Validation

The generated input SHA-256 is
`e99971aa6c18b17266a5a9b4084fcbffd4085f1edec803ff63b23f528cba7caf`.
The full pytest run passed 1,607 tests, including generated file checks
and strict and draft site builds. The remaining snapshot comparison
passed separately using the owner’s clone at the exact pinned revision.
The warning-fatal Lean build passed all 30,306 jobs.
The default lint invocation passed the root library and then exited 137
while processing the separate open-problem solution targets. The PR checks
for the core and all 50 changed handwritten modules passed in smaller groups
with `lake lint -- --no-build`. No solution modules changed on this branch.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
