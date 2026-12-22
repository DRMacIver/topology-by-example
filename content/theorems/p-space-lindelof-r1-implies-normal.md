---
name: Lindelöf R₁ P-spaces are normal
kind: implication
hypotheses: [p-space, lindelof, r1]
conclusion: normal
status: lean
lean: TopologyByExample.QuotientImplications.normalSpace_of_pSpace_lindelof
---
## Statement

Every [Lindelöf](../properties/lindelof.md) [R₁](../properties/r1.md) [P-space](../properties/p-space.md) is [normal](../properties/normal.md).

## Proof

Let $X_0$ be the [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of $X$. Since $X$ is R₁, [the space $X_0$ is Hausdorff](kolmogorov-quotient-r1.md). Like $X$, the quotient [is a P-space](kolmogorov-quotient-p-space.md) and [is Lindelöf](kolmogorov-quotient-lindelof.md).

A Lindelöf Hausdorff P-space [is normal](p-space-lindelof-normal.md), so $X_0$ is normal. Finally the conclusion [passes back from $X_0$ to $X$](kolmogorov-quotient-normal.md). $\blacksquare$
