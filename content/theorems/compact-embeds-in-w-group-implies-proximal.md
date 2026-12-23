---
name: Compact spaces that embed in W-groups are proximal
kind: implication
hypotheses: [compact, embeds-in-w-group]
conclusion: proximal
status: lean
lean: TopologyByExample.QuotientImplications.proximalSpace_of_compact_embedsInWGroup
---
## Statement

Every [compact](../properties/compact.md) space that [embeds in a W-group](../properties/embeds-in-w-group.md) is [proximal](../properties/proximal.md).

## Proof

Let $X_0$ be the [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of $X$. A space that embeds in a W-group is [completely regular](embeds-in-w-group-implies-completely-regular.md), hence [regular](completely-regular-implies-regular.md) and [R₀](regular-implies-r0.md), so [the space $X_0$ is T₁](kolmogorov-quotient-r0.md). Like $X$, the quotient [is compact](kolmogorov-quotient-compact.md) and [embeds in a topological $W$-group](kolmogorov-quotient-embeds-in-w-group.md).

A space embedding in a W-group is [completely regular](embeds-in-w-group-implies-completely-regular.md), and a completely regular T₁ space is Hausdorff. So $X_0$ is Hausdorff. A compact Hausdorff space embedding in a W-group is [Corson compact](t2-compact-embeds-in-w-group-implies-corson-compact.md), hence [proximal](corson-compact-implies-proximal.md). Finally the conclusion [passes back from $X_0$ to $X$](kolmogorov-quotient-proximal.md). $\blacksquare$
