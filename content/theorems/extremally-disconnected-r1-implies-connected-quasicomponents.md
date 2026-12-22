---
name: Extremally disconnected R₁ spaces have connected quasicomponents
kind: implication
hypotheses: [extremally-disconnected, r1]
conclusion: connected-quasicomponents
status: lean
lean: TopologyByExample.QuotientImplications.connectedQuasicomponents_of_extremallyDisconnected
---
## Statement

Every [extremally disconnected](../properties/extremally-disconnected.md) [R₁](../properties/r1.md) space has [connected quasicomponents](../properties/connected-quasicomponents.md).

## Proof

Let $X_0$ be the [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of $X$. Since $X$ is R₁, [the space $X_0$ is Hausdorff](kolmogorov-quotient-r1.md). Like $X$, the quotient [is extremally disconnected](kolmogorov-quotient-extremally-disconnected.md).

An extremally disconnected Hausdorff space [is totally separated](extremally-disconnected-t2-implies-totally-separated.md), and totally separated spaces [have connected quasicomponents](totally-separated-implies-connected-quasicomponents.md). So $X_0$ has connected quasicomponents. Finally the conclusion [passes back from $X_0$ to $X$](kolmogorov-quotient-connected-quasicomponents.md). $\blacksquare$
