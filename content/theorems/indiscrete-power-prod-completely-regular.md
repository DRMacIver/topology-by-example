---
name: "Power-continuum indiscrete product preserves and reflects Completely regular"
kind: transfer
operator: indiscrete-power-prod
rule: iff-all
property: completely-regular
status: lean
lean: TopologyByExample.IndiscreteProd.completelyRegularSpace_iff
---
## Statement

The [power-continuum indiscrete product](../operators/indiscrete-power-prod.md) $X \times I_{2^{\mathfrak{c}}}$ has the property [Completely regular](../properties/completely-regular.md) if and only if $X$ does.

## Proof

The first-factor projection induces a homeomorphism $\operatorname{KQ}(X \times I_{2^{\mathfrak{c}}}) \cong \operatorname{KQ}(X)$, and the property transfers in both directions along the [Kolmogorov quotient](kolmogorov-quotient-completely-regular.md). $\blacksquare$
