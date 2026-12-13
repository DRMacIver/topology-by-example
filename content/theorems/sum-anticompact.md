---
name: Anticompactness and disjoint sums
kind: transfer
operator: sum
lean_universe: shared
rule: iff-all
property: anticompact
status: lean
lean: TopologyByExample.Factors.ClosedCover.anti_iff
lean_proof: (TopologyByExample.Factors.ClosedCover.sum (X := X) (Y := Y)).anti_iff
---
## Statement

The [disjoint sum](../operators/sum.md) $X\sqcup Y$ is [anticompact](../properties/anticompact.md) if and only if both $X$ and $Y$ are anticompact.

## Proof

The two summands are closed subspaces covering the whole space. Anticompactness passes to subspaces, since compact subsets stay compact under inclusion. Conversely a compact set intersects each closed summand in a compact subset. If these two intersections are finite so is the original set. $\blacksquare$
