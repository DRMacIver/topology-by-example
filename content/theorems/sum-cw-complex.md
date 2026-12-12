---
name: A disjoint sum is a CW-complex iff both summands are
kind: transfer
lean_universe: shared
operator: sum
rule: iff-all
property: cw-complex
status: lean
lean: TopologyByExample.CWComplexes.sum_cwComplexSpace_iff
---
## Statement

The [disjoint sum](../operators/sum.md) $X\sqcup Y$ is a
[CW-complex](../properties/cw-complex.md) if and only if both $X$ and $Y$ are.

## Proof

Given CW structures on $X$ and $Y$, take all their cells, composing
each characteristic map with the inclusion of its summand. The sum
is Hausdorff, and the closure-finiteness condition holds separately
in each summand. A set in the sum is closed precisely when its traces
on both summands are closed, so these cells give the weak topology.

Conversely, in a CW structure on $X\sqcup Y$, the image of every
closed ball under its characteristic map is connected and therefore
lies in just one summand. Taking the cells in $X$ gives a CW structure
there. Indeed, each boundary lies in finitely many lower cells of
the same summand, and a subset of $X$ meeting all its closed cells in
closed sets also meets every closed cell in the sum in a closed set,
since the other intersections are empty. The same argument applies to $Y$. $\blacksquare$
