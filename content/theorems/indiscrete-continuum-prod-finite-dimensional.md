---
name: "Continuum indiscrete product preserves and reflects finite-dimensional"
kind: transfer
operator: indiscrete-continuum-prod
rule: iff-all
property: finite-dimensional
status: lean
lean: TopologyByExample.IndiscreteProd.finiteDimensionalSpace_iff
---
## Statement

The [continuum indiscrete product](../operators/indiscrete-continuum-prod.md) $X \times I_{\mathfrak{c}}$ has the property [finite-dimensional](../properties/finite-dimensional.md)
if and only if $X$ does.

## Proof

The open sets of $X \times I_{\mathfrak{c}}$ are precisely the saturated sets $V \times I$ with $V \subseteq X$ open, so the covering dimensions of $X \times I_{\mathfrak{c}}$ and $X$ agree via the Kolmogorov quotient. $\blacksquare$
