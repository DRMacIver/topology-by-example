---
name: Density in the cube
order: 1
status: lean
lean: TopologyByExample.PowerRows.dense
---
## Statement

For every matrix satisfying the [two row conditions](../index.md),
$X_M$ is dense in $\{0,1\}^J$.

## Proof

A nonempty basic open set fixes finitely many bits. Some countable
height distinguishes its finitely many columns by their initial
segments. Prescribe each required bit on the corresponding cone at
that height. These cones are pairwise disjoint, so the condition is
realizable. The first row condition supplies the desired row.
$\blacksquare$
