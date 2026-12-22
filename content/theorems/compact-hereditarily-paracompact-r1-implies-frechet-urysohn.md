---
name: Compact hereditarily paracompact R₁ spaces are Fréchet–Urysohn
kind: implication
hypotheses: [compact, hereditarily-paracompact, r1]
conclusion: frechet-urysohn
status: lean
lean: TopologyByExample.QuotientImplications.frechetUrysohnSpace_of_compact_hereditarilyParacompact
---
## Statement

Every [compact](../properties/compact.md) [hereditarily paracompact](../properties/hereditarily-paracompact.md) [R₁](../properties/r1.md) space is [Fréchet–Urysohn](../properties/frechet-urysohn.md).

## Proof

Let $X_0$ be the [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of $X$. Since $X$ is R₁, [the space $X_0$ is Hausdorff](kolmogorov-quotient-r1.md). Like $X$, the quotient [is compact](kolmogorov-quotient-compact.md) and [is hereditarily paracompact](kolmogorov-quotient-hereditarily-paracompact.md).

A compact Hausdorff hereditarily paracompact space [is Fréchet–Urysohn](compact-t2-hereditarily-paracompact-implies-frechet-urysohn.md), so $X_0$ is. Finally the conclusion [passes back from $X_0$ to $X$](kolmogorov-quotient-frechet-urysohn.md). $\blacksquare$
