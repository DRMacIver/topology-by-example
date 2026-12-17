---
name: "Power-continuum indiscrete product preserves and reflects Locally path connected"
kind: transfer
operator: indiscrete-power-prod
rule: iff-all
property: locally-path-connected
status: lean
lean: TopologyByExample.IndiscreteProd.locallyPathConnectedSpace_iff
---
## Statement

The [power-continuum indiscrete product](../operators/indiscrete-power-prod.md) $X \times I_{2^{\mathfrak{c}}}$ has the property [Locally path connected](../properties/locally-path-connected.md) if and only if $X$ does.

## Proof

The first-factor projection induces a homeomorphism $\operatorname{KQ}(X \times I_{2^{\mathfrak{c}}}) \cong \operatorname{KQ}(X)$, and the property transfers in both directions along the [Kolmogorov quotient](kolmogorov-quotient-locally-path-connected.md). $\blacksquare$
