---
name: A disjoint sum is hereditarily separable iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: hereditarily-separable
axioms: []
status: lean
lean: TopologyByExample.CompactHausdorff.hereditarilySeparableSpace_sum_iff
---
## Statement

$X \sqcup Y$ is [hereditarily separable](../properties/hereditarily-separable.md) if and only if
$X$ and $Y$ are both hereditarily separable.

## Proof

Every subspace $S \subseteq X \sqcup Y$ is homeomorphic to the disjoint sum
$(S \cap X) \sqcup (S \cap Y)$, and a disjoint sum is separable if and only if both summands are
separable. Conversely, every subspace of $X$ or $Y$ embeds as a subspace of $X \sqcup Y$.
$\blacksquare$
