---
name: 'Separating a single cut'
order: 3
status: lean
lean: TopologyByExample.FiniteTests.Data.cut_iff
---
## Statement

The sides of a cut admit disjoint open neighbourhoods if and
only if an assignment of finite test sets separates that cut.

## Proof

*Sufficiency.* Take on each side the union of the $V(y,J_y,0)$
for its tips. The [conflict test](conflicts.md) gives disjointness.

*Necessity.* Choose a basic neighbourhood at each tip inside the
open set on its side. The same test gives a conflict across every
pair on opposite sides. $\blacksquare$
