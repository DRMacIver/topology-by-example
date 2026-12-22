---
name: "Indiscrete double preserves and reflects submetacompact"
kind: transfer
operator: indiscrete-double
rule: iff-all
property: submetacompact
status: lean
lean: TopologyByExample.IndiscreteProd.submetacompactSpace_iff
---
## Statement

The [indiscrete double](../operators/indiscrete-double.md) $X \times I_2$ has the property [submetacompact](../properties/submetacompact.md)
if and only if $X$ does.

## Proof

Because every open set in $X \times I_2$ has the form $V \times I$ with $V \subseteq X$ open, sequences of open refinements transfer back and forth between $X$ and $X \times I_2$ by taking slices $V = \{x : (x, i_0) \in U\}$ and products $V \times I$, preserving point-finiteness at every point. $\blacksquare$
