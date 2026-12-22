---
name: "Countable indiscrete product preserves and reflects Extremally disconnected"
kind: transfer
operator: indiscrete-countable-prod
rule: iff-all
property: extremally-disconnected
status: lean
lean: TopologyByExample.IndiscreteProd.extremallyDisconnected_iff
---
## Statement

The [countable indiscrete product](../operators/indiscrete-countable-prod.md) $X \times I_{\aleph_0}$ has the property [Extremally disconnected](../properties/extremally-disconnected.md) if and only if $X$ does.

## Proof

The first-factor projection induces a homeomorphism $\operatorname{KQ}(X \times I_{\aleph_0}) \cong \operatorname{KQ}(X)$, and the property transfers in both directions along the [Kolmogorov quotient](kolmogorov-quotient-extremally-disconnected.md). $\blacksquare$
