---
name: Countably compact perfectly normal spaces are hereditarily collectionwise normal
kind: implication
hypotheses: [countably-compact, perfectly-normal]
conclusion: hereditarily-collectionwise-normal
status: lean
lean: TopologyByExample.QuotientImplications.hereditarilyCollectionwiseNormalSpace_of_countablyCompact
---
## Statement

Every [countably compact](../properties/countably-compact.md) [perfectly normal](../properties/perfectly-normal.md) space is [hereditarily collectionwise normal](../properties/hereditarily-collectionwise-normal.md).

## Proof

Let $X_0$ be the [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of $X$. A perfectly normal space [is R₀](perfectly-normal-implies-r0.md), so [the space $X_0$ is T₁](kolmogorov-quotient-r0.md). Like $X$, the quotient [is countably compact](kolmogorov-quotient-countably-compact.md) and [is perfectly normal](kolmogorov-quotient-perfectly-normal.md).

Closed sets of $X_0$ are [$G_\delta$](perfectly-normal-implies-gdelta-space.md) sets, and $X_0$ is [completely normal](perfectly-normal-implies-completely-normal.md). An infinite closed discrete subset would contain a sequence of distinct points with no cluster point, which countable compactness excludes. So every closed discrete subset of $X_0$ is finite, and $X_0$ has [countable extent](../properties/countable-extent.md). A T₁ $G_\delta$ space of countable extent [has countable spread](countable-extent-t1-gdelta-space-implies-countable-spread.md), and a completely normal space of countable spread [is hereditarily collectionwise normal](completely-normal-countable-spread-implies-hereditarily-collectionwise-normal.md). Finally the conclusion [passes back from $X_0$ to $X$](kolmogorov-quotient-hereditarily-collectionwise-normal.md). $\blacksquare$
