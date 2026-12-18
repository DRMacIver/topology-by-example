---
name: "Power-continuum indiscrete product preserves and reflects Has a σ-locally finite base"
kind: transfer
operator: indiscrete-power-prod
rule: iff-all
property: sigma-locally-finite-base
status: lean
lean: TopologyByExample.IndiscreteProd.sigmaLocallyFiniteBase_iff
---
## Statement

The [power-continuum indiscrete product](../operators/indiscrete-power-prod.md) $X \times I_{2^{\mathfrak{c}}}$ has the property [Has a σ-locally finite base](../properties/sigma-locally-finite-base.md) if and only if $X$ does.

## Proof

The first-factor projection induces a homeomorphism $\operatorname{KQ}(X \times I_{2^{\mathfrak{c}}}) \cong \operatorname{KQ}(X)$, and the property transfers in both directions along the [Kolmogorov quotient](kolmogorov-quotient-sigma-locally-finite-base.md). $\blacksquare$
