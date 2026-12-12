---
name: Disjoint sums of noncompact linearly orderable spaces
kind: transfer
operator: sum
clauses:
  - [~arg1.linearly-orderable, ~arg2.linearly-orderable, arg1.compact, arg2.compact, result.linearly-orderable]
status: lean
lean: TopologyByExample.PolishSpaces.sum_linearlyOrderable_of_noncompact
lean_proof: "fun hX hY ↦ or_iff_not_imp_left.mpr fun hnX ↦ or_iff_not_imp_left.mpr fun hnY ↦ TopologyByExample.PolishSpaces.sum_linearlyOrderable_of_noncompact hnX hnY hX hY"
---
## Statement

If $X$ and $Y$ are [noncompact](../properties/compact.md)
[linearly orderable](../properties/linearly-orderable.md) spaces, then their
[disjoint sum](../operators/sum.md) $X \sqcup Y$ is linearly orderable.

## Proof

Choose compatible orders on both summands. If $X$ has a greatest element
but no least element, reverse its order. If it has both endpoints, it cannot
have the least-upper-bound property, since a complete linear order with both
endpoints is compact in its order topology. Take a nonempty subset $S$
without a supremum. Its upper bounds form a final segment $B$ without a least
element. Each point of the complementary initial segment $A$ is strictly below
some point of $S$, which itself lies in $A$ since $S$ has no greatest element.
Thus $A$ has no greatest element either, and both segments are open.

Place $B$ before $A$, keeping the order within each.
The old greatest and least elements now form an adjacent pair, so the segments
remain open and the topology is unchanged. The new order has no greatest
element.

The same construction on $Y$, followed by reversal, gives a compatible order
without a least element. Place $X$ before $Y$. Each point of $X$ lies in an
open initial ray contained in $X$, and each point of $Y$ lies in an open final
ray contained in $Y$. Both summands are therefore open and retain their order
topologies, giving precisely the disjoint sum topology. $\blacksquare$
