---
name: "Double-power-continuum indiscrete product preserves and reflects submetacompact"
kind: transfer
operator: indiscrete-super-prod
rule: iff-all
property: submetacompact
status: lean
lean: TopologyByExample.IndiscreteProd.submetacompactSpace_iff
---
## Statement

The [double-power-continuum indiscrete product](../operators/indiscrete-super-prod.md) $X \times I_{2^{2^{\mathfrak{c}}}}$ has the property [submetacompact](../properties/submetacompact.md)
if and only if $X$ does.

## Proof

Because every open set in $X \times I_{2^{2^{\mathfrak{c}}}}$ has the form $V \times I$ with $V \subseteq X$ open, sequences of open refinements transfer back and forth between $X$ and $X \times I_{2^{2^{\mathfrak{c}}}}$ by taking slices $V = \{x : (x, i_0) \in U\}$ and products $V \times I$, preserving point-finiteness at every point. $\blacksquare$
