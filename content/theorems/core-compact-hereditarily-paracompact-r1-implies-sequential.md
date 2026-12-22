---
name: Core-compact hereditarily paracompact R₁ spaces are sequential
kind: implication
hypotheses: [core-compact, hereditarily-paracompact, r1]
conclusion: sequential
status: lean
lean: TopologyByExample.QuotientImplications.sequentialSpace_of_coreCompact_hereditarilyParacompact
---
## Statement

Every [core-compact](../properties/core-compact.md) [hereditarily paracompact](../properties/hereditarily-paracompact.md) [R₁](../properties/r1.md) space is [sequential](../properties/sequential.md).

## Proof

Let $X_0$ be the [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of $X$. Since $X$ is R₁, [the space $X_0$ is Hausdorff](kolmogorov-quotient-r1.md). Like $X$, the quotient [is core-compact](kolmogorov-quotient-core-compact.md) and [is hereditarily paracompact](kolmogorov-quotient-hereditarily-paracompact.md).

The Hausdorff space $X_0$ is [sober](t2-implies-sober.md), hence [well-filtered](sober-implies-well-filtered.md) and [coherent](r1-implies-coherent.md). A well-filtered coherent core-compact space [is a k₂-space](well-filtered-coherent-core-compact-implies-k2-space.md), a locally Hausdorff k₂-space [is a k₃-space](locally-hausdorff-k2-space-implies-k3-space.md), and a hereditarily paracompact k₃-space [is sequential](hereditarily-paracompact-k3-space-implies-sequential.md). Finally the conclusion [passes back from $X_0$ to $X$](kolmogorov-quotient-sequential.md). $\blacksquare$
