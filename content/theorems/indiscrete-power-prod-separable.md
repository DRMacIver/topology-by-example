---
name: "Power-continuum indiscrete product preserves and reflects Separable"
kind: transfer
operator: indiscrete-power-prod
rule: iff-all
property: separable
status: lean
lean: TopologyByExample.IndiscreteProd.separableSpace_iff
---
## Statement

The [power-continuum indiscrete product](../operators/indiscrete-power-prod.md) $X \times I_{2^{\mathfrak{c}}}$ has the property [Separable](../properties/separable.md) if and only if $X$ does.

## Proof

The first-factor projection induces a homeomorphism $\operatorname{KQ}(X \times I_{2^{\mathfrak{c}}}) \cong \operatorname{KQ}(X)$, and the property transfers in both directions along the [Kolmogorov quotient](kolmogorov-quotient-separable.md). $\blacksquare$
