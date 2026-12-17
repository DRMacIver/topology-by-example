---
name: "Power-continuum indiscrete product preserves and reflects Metacompact"
kind: transfer
operator: indiscrete-power-prod
rule: iff-all
property: metacompact
status: lean
lean: TopologyByExample.IndiscreteProd.metacompactSpace_iff
---
## Statement

The [power-continuum indiscrete product](../operators/indiscrete-power-prod.md) $X \times I_{2^{\mathfrak{c}}}$ has the property [Metacompact](../properties/metacompact.md) if and only if $X$ does.

## Proof

The first-factor projection induces a homeomorphism $\operatorname{KQ}(X \times I_{2^{\mathfrak{c}}}) \cong \operatorname{KQ}(X)$, and the property transfers in both directions along the [Kolmogorov quotient](kolmogorov-quotient-metacompact.md). $\blacksquare$
