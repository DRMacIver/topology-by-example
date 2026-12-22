---
name: "Continuum indiscrete product preserves and reflects submetacompact"
kind: transfer
operator: indiscrete-continuum-prod
rule: iff-all
property: submetacompact
status: lean
lean: TopologyByExample.IndiscreteProd.submetacompactSpace_iff
---
## Statement

The [continuum indiscrete product](../operators/indiscrete-continuum-prod.md) $X \times I_{\mathfrak{c}}$ has the property [submetacompact](../properties/submetacompact.md)
if and only if $X$ does.

## Proof

Because every open set in $X \times I_{\mathfrak{c}}$ has the form $V \times I$ with $V \subseteq X$ open, sequences of open refinements transfer back and forth between $X$ and $X \times I_{\mathfrak{c}}$ by taking slices $V = \{x : (x, i_0) \in U\}$ and products $V \times I$, preserving point-finiteness at every point. $\blacksquare$
