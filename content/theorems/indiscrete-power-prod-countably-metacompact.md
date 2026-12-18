---
name: "Power-continuum indiscrete product preserves and reflects Countably metacompact"
kind: transfer
operator: indiscrete-power-prod
rule: iff-all
property: countably-metacompact
status: lean
lean: TopologyByExample.IndiscreteProd.countablyMetacompactSpace_iff
---
## Statement

The [power-continuum indiscrete product](../operators/indiscrete-power-prod.md) $X \times I_{2^{\mathfrak{c}}}$ has the property [Countably metacompact](../properties/countably-metacompact.md) if and only if $X$ does.

## Proof

The first-factor projection induces a homeomorphism $\operatorname{KQ}(X \times I_{2^{\mathfrak{c}}}) \cong \operatorname{KQ}(X)$, and the property transfers in both directions along the [Kolmogorov quotient](kolmogorov-quotient-countably-metacompact.md). $\blacksquare$
