---
name: Disjoint sums of Lindelöf Σ-spaces
kind: transfer
operator: sum
rule: iff-all
property: lindelof-sigma
status: lean
lean: TopologyByExample.LindelofSigma.sum_iff
---
## Statement

The [disjoint sum](../operators/sum.md) of two spaces is a [Lindelöf Σ-space](../properties/lindelof-sigma.md)
if and only if both summands are Lindelöf Σ-spaces.

## Proof

*From the summands to the sum.* Use their inclusions in the
[countable union theorem](lindelof-sigma-countable-images.md).

*From the sum to the summands.* Both inclusions are closed with compact
fibres. Apply the [proper preimage theorem](lindelof-sigma-proper-preimages.md). $\blacksquare$
