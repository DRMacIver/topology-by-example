---
name: "Continuum indiscrete product preserves and reflects Locally relatively compact"
kind: transfer
operator: indiscrete-continuum-prod
rule: iff-all
property: locally-relatively-compact
status: lean
lean: TopologyByExample.IndiscreteProd.locallyRelativelyCompactSpace_iff
---
## Statement

The [continuum indiscrete product](../operators/indiscrete-continuum-prod.md) $X \times I_{\mathfrak{c}}$ has the property [Locally relatively compact](../properties/locally-relatively-compact.md) if and only if $X$ does.

## Proof

The first-factor projection induces a homeomorphism $\operatorname{KQ}(X \times I_{\mathfrak{c}}) \cong \operatorname{KQ}(X)$, and the property transfers in both directions along the [Kolmogorov quotient](kolmogorov-quotient-locally-relatively-compact.md). $\blacksquare$
