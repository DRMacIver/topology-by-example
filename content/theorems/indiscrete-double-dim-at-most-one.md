---
name: "Indiscrete double preserves and reflects covering dimension at most $1$"
kind: transfer
operator: indiscrete-double
rule: iff-all
property: dim-at-most-one
status: lean
lean: TopologyByExample.IndiscreteProd.dimAtMostOneSpace_iff
---
## Statement

The [indiscrete double](../operators/indiscrete-double.md) $X \times I_2$ has the property [covering dimension at most $1$](../properties/dim-at-most-one.md)
if and only if $X$ does.

## Proof

The open sets of $X \times I_2$ are precisely the saturated sets $V \times I$ with $V \subseteq X$ open, so the open-cover lattices of $X \times I_2$ and $X$ are isomorphic via the Kolmogorov quotient. $\blacksquare$
