# π-Base completion, explicit assertions

At `66ba6dd1b` the catalogue maps all 227 spaces and 251 properties in
π-Base snapshot `3e5220e8b1f35e3e48556b3ed31d2871dbfcec48`. The coverage
test now requires a Lean-backed value for every explicit assertion and
checks the two exceptions by source identifier.

| Audit category | Explicit | With π-Base deductions |
| --- | ---: | ---: |
| Matching proofs | 2,124 | 47,427 |
| Conditional matches | 20 | 596 |
| Proof outstanding | 0 | 6,474 |
| Opposite value proved | 2 | 5 |
| Total | 2,146 | 54,502 |

The conditional assertions use CH for Miller's biconnected set (five)
and the special and generic Luzin sets (eight and seven). The integer
broom fails complete normality and Michael's subspace of Bing's example
is perfectly normal. The source and the five differences remain pinned.

## Interpreting the two final constructions

For S000172, §2.5 of Kannan and Rajagopalan, the neighbourhood condition
on p. 122 must be read as simultaneous containment of a suitable cofinite
union for each assigned pair. Literal membership of the same set in all
the families of unions would be incompatible for disjoint cones. The
assignment is given only away from the roots, so no additional condition
is imposed at a root. The choices of rows, parity bijections and first-letter
swaps are specified in the construction. Independent binary tests supply
the incomparable ultrafilters.

For S000197 the charts follow §1 of Rudin. The recursion uses a well-founded
dependency order and default charts outside the prescribed cases. Both
constructions have been checked without additional set-theoretic axioms.

## Checks

The generated input SHA-256 is
`a64d47fe33cf7170fff866682b3ce8d1ca6e0f15e67553472dc1543918b6f835`.
The warning-fatal build passed all 31,158 jobs. Root library lint and the
grouped core and changed-module checks passed. All 1,612 Python tests
passed, including the two site builds. The next
stage covers inferred values by adding general implications to the theory.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
