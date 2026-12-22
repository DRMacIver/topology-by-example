---
name: Compact R₁ spaces have connected quasicomponents
kind: implication
hypotheses: [compact, r1]
conclusion: connected-quasicomponents
status: lean
lean: TopologyByExample.QuotientImplications.connectedQuasicomponents_of_compact
---
## Statement

Every [compact](../properties/compact.md) [R₁](../properties/r1.md) space has [connected quasicomponents](../properties/connected-quasicomponents.md).

## Proof

Let $X_0$ be the [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of $X$. Since $X$ is R₁, [the space $X_0$ is Hausdorff](kolmogorov-quotient-r1.md). Like $X$, the quotient [is compact](kolmogorov-quotient-compact.md).

A compact Hausdorff space [has connected quasicomponents](compact-t2-implies-connected-quasicomponents.md), so $X_0$ does. Finally the conclusion [passes back from $X_0$ to $X$](kolmogorov-quotient-connected-quasicomponents.md). $\blacksquare$
