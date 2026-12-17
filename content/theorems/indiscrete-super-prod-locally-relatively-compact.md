---
name: "Double-power-continuum indiscrete product preserves and reflects Locally relatively compact"
kind: transfer
operator: indiscrete-super-prod
rule: iff-all
property: locally-relatively-compact
status: lean
lean: TopologyByExample.IndiscreteProd.locallyRelativelyCompactSpace_iff
---
## Statement

The [double-power-continuum indiscrete product](../operators/indiscrete-super-prod.md) $X \times I_{2^{2^{\mathfrak{c}}}}$ has the property [Locally relatively compact](../properties/locally-relatively-compact.md) if and only if $X$ does.

## Proof

The first-factor projection induces a homeomorphism $\operatorname{KQ}(X \times I_{2^{2^{\mathfrak{c}}}}) \cong \operatorname{KQ}(X)$, and the property transfers in both directions along the [Kolmogorov quotient](kolmogorov-quotient-locally-relatively-compact.md). $\blacksquare$
