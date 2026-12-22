---
name: Countably compact perfectly normal R₀ spaces are hereditarily collectionwise normal
kind: implication
hypotheses: [countably-compact, perfectly-normal, r0]
conclusion: hereditarily-collectionwise-normal
status: lean
lean: TopologyByExample.QuotientImplications.hereditarilyCollectionwiseNormalSpace_of_countablyCompact
---
## Statement

Every [countably compact](../properties/countably-compact.md) [perfectly normal](../properties/perfectly-normal.md) [R₀](../properties/r0.md) space is [hereditarily collectionwise normal](../properties/hereditarily-collectionwise-normal.md).

## Proof

Let $X_0$ be the [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of $X$. Since $X$ is R₀, [the space $X_0$ is T₁](kolmogorov-quotient-r0.md). Like $X$, the quotient [is countably compact](kolmogorov-quotient-countably-compact.md) and [is perfectly normal](kolmogorov-quotient-perfectly-normal.md).

Closed sets of $X_0$ are [G<sub>δ</sub>](perfectly-normal-implies-gdelta-space.md) it is completely normal, and it has countable extent, since it is countably compact. A T₁ space of this kind [has countable spread](countable-extent-t1-gdelta-space-implies-countable-spread.md), and a completely normal space of countable spread [is hereditarily collectionwise normal](completely-normal-countable-spread-implies-hereditarily-collectionwise-normal.md). Finally the conclusion [passes back from $X_0$ to $X$](kolmogorov-quotient-hereditarily-collectionwise-normal.md). $\blacksquare$
