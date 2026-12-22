---
name: Path connected Rothberger R₁ spaces are indiscrete
kind: implication
hypotheses: [rothberger, path-connected, r1]
conclusion: indiscrete
status: lean
lean: TopologyByExample.QuotientImplications.indiscreteTopology_of_rothberger_pathPreconnected
---
## Statement

Every [path connected](../properties/path-connected.md) [Rothberger](../properties/rothberger.md) [R₁](../properties/r1.md) space is [indiscrete](../properties/indiscrete.md).

## Proof

Let $X_0$ be the [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of $X$. Since $X$ is R₁, [the space $X_0$ is Hausdorff](kolmogorov-quotient-r1.md). Like $X$, the quotient [is Rothberger](kolmogorov-quotient-rothberger.md) and [is path connected](kolmogorov-quotient-path-connected.md).

A Hausdorff Rothberger space [is totally path disconnected](t2-rothberger-implies-totally-path-disconnected.md), so $X_0$ is. The quotient is also path connected, being a continuous image of $X$. A totally path disconnected path connected space [has at most one point](totally-path-disconnected-path-connected-implies-subsingleton.md), so all points of $X$ are topologically indistinguishable. $\blacksquare$
