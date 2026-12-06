---
name: A disjoint sum is hereditarily paracompact iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: hereditarily-paracompact
axioms: []
status: lean
lean: TopologyByExample.CompactHausdorff.hereditarilyParacompactSpace_sum_iff
---
## Statement

$X \sqcup Y$ is [hereditarily paracompact](../properties/hereditarily-paracompact.md) if and only
if $X$ and $Y$ are both hereditarily paracompact.

## Proof

Every subspace $S \subseteq X \sqcup Y$ is homeomorphic to the disjoint sum
$(S \cap X) \sqcup (S \cap Y)$, and a disjoint sum is paracompact if and only if both summands are
paracompact. Conversely, every subspace of $X$ or $Y$ embeds as a subspace of $X \sqcup Y$.
$\blacksquare$
