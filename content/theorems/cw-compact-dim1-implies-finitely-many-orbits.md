---
name: Compact one-dimensional CW-complexes have finitely many orbits
kind: implication
hypotheses:
- cw-complex
- compact
- dim-at-most-one
conclusion: finitely-many-orbits
status: lean
lean: TopologyByExample.CWComplexes.cw_compact_dimAtMostOne_finitelyManyOrbits
---
## Statement

Every [compact](../properties/compact.md) [CW-complex](../properties/cw-complex.md) of [covering dimension at most one](../properties/dim-at-most-one.md) has [finitely many orbits](../properties/finitely-many-orbits.md) under its autohomeomorphism group.

## Proof

A compact CW-complex has finitely many cells, and covering dimension at most one rules out cells of dimension $2$ or higher, so the space is a finite $1$-dimensional CW-complex (a finite multigraph). Any two points in the same open $1$-cell are mapped to one another by an interval-stretching autohomeomorphism supported in that open $1$-cell and fixing its complement pointwise. Consequently every homeomorphism orbit meets the finite set consisting of all $0$-cells together with one point from each open $1$-cell. $\blacksquare$
