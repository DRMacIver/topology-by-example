---
name: "Double-power-continuum indiscrete product preserves and reflects finite-dimensional"
kind: transfer
operator: indiscrete-super-prod
rule: iff-all
property: finite-dimensional
status: lean
lean: TopologyByExample.IndiscreteProd.finiteDimensionalSpace_iff
---
## Statement

The [double-power-continuum indiscrete product](../operators/indiscrete-super-prod.md) $X \times I_{2^{2^{\mathfrak{c}}}}$ has the property [finite-dimensional](../properties/finite-dimensional.md)
if and only if $X$ does.

## Proof

The open sets of $X \times I_{2^{2^{\mathfrak{c}}}}$ are precisely the saturated sets $V \times I$ with $V \subseteq X$ open, so the covering dimensions of $X \times I_{2^{2^{\mathfrak{c}}}}$ and $X$ agree via the Kolmogorov quotient. $\blacksquare$
