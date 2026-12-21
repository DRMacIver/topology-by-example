---
name: "Countable indiscrete product preserves and reflects submetacompact"
kind: transfer
operator: indiscrete-countable-prod
rule: iff-all
property: submetacompact
status: lean
lean: TopologyByExample.IndiscreteProd.submetacompactSpace_iff
---
## Statement

The [countable indiscrete product](../operators/indiscrete-countable-prod.md) $X \times I_{\aleph_0}$ has the property [submetacompact](../properties/submetacompact.md)
if and only if $X$ does.

## Proof

Because every open set in $X \times I_{\aleph_0}$ has the form $V \times I$ with $V \subseteq X$ open, sequences of open refinements transfer back and forth between $X$ and $X \times I_{\aleph_0}$ by taking slices $V = \{x : (x, i_0) \in U\}$ and products $V \times I$, preserving point-finiteness at every point. $\blacksquare$
