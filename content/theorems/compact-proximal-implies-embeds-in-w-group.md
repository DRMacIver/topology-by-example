---
name: Compact proximal spaces embed in W-groups
kind: implication
hypotheses: [compact, proximal]
conclusion: embeds-in-w-group
status: lean
lean: TopologyByExample.QuotientImplications.embedsInWGroup_of_compact_proximal
---
## Statement

Every [compact](../properties/compact.md) [proximal](../properties/proximal.md) space [embeds in a W-group](../properties/embeds-in-w-group.md).

## Proof

Let $X_0$ be the [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of $X$. A proximal space is [completely regular](proximal-implies-completely-regular.md), hence [regular](completely-regular-implies-regular.md) and [R₀](regular-implies-r0.md), so [the space $X_0$ is T₁](kolmogorov-quotient-r0.md). Like $X$, the quotient [is compact](kolmogorov-quotient-compact.md) and [is proximal](kolmogorov-quotient-proximal.md).

The space $X_0$ is [collectionwise normal](proximal-implies-collectionwise-normal.md), hence [collectionwise Hausdorff](collectionwise-normal-implies-collectionwise-hausdorff.md), and being T₁ it is [Hausdorff](collectionwise-hausdorff-t1-implies-t2.md). A compact Hausdorff proximal space is [Corson compact](t2-compact-proximal-implies-corson-compact.md), so it [embeds in a W-group](corson-compact-implies-embeds-in-w-group.md). Finally the conclusion [passes back from $X_0$ to $X$](kolmogorov-quotient-embeds-in-w-group.md). $\blacksquare$
