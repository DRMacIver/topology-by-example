---
name: "Double-power-continuum indiscrete product preserves and reflects covering dimension at most $1$"
kind: transfer
operator: indiscrete-super-prod
rule: iff-all
property: dim-at-most-one
status: lean
lean: TopologyByExample.IndiscreteProd.dimAtMostOneSpace_iff
---
## Statement

The [double-power-continuum indiscrete product](../operators/indiscrete-super-prod.md) $X \times I_{2^{2^{\mathfrak{c}}}}$ has the property [covering dimension at most $1$](../properties/dim-at-most-one.md)
if and only if $X$ does.

## Proof

The open sets of $X \times I_{2^{2^{\mathfrak{c}}}}$ are precisely the saturated sets $V \times I$ with $V \subseteq X$ open, so the open-cover lattices of $X \times I_{2^{2^{\mathfrak{c}}}}$ and $X$ are isomorphic via the Kolmogorov quotient. $\blacksquare$
