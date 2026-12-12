---
name: A disjoint sum is aspherical iff both summands are
kind: transfer
lean_universe: shared
operator: sum
rule: iff-all
property: aspherical
status: lean
lean: TopologyByExample.CWComplexes.sum_aspherical_iff
---
## Statement

The [disjoint sum](../operators/sum.md) $X \sqcup Y$ is [aspherical](../properties/aspherical.md) if and only if both $X$ and $Y$ are aspherical.

## Proof

A based map from an $n$-cube with $n\ge 2$ sends the whole boundary to
the basepoint. Its image lies in the summand containing that point,
since the cube is connected and the summands are clopen. The same
holds for homotopies relative to the boundary. Thus the higher homotopy
groups at each point are precisely those of its summand. $\blacksquare$
