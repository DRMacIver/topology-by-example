---
name: A disjoint sum is strongly Choquet iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: strongly-choquet
axioms: []
status: lean
lean: TopologyByExample.StronglyChoquetSpace.sum_iff
---
## Statement

The [disjoint sum](../operators/sum.md) $X \sqcup Y$ is
[strongly Choquet](../properties/strongly-choquet.md)
if and only if both summands are strongly Choquet.

## Proof

A winning strategy restricts to any open subspace. Indeed, the moves
there are legal in the ambient space, and every reply lies inside the
preceding move. This proves the implication from the sum to the summands.

Conversely, the first marked point lies in one summand. Restrict the first
move to that summand and play its winning strategy. The reply is open in
the sum and contains the marked point. All later moves are confined to
the same summand, where the strategy guarantees a common point. $\blacksquare$
