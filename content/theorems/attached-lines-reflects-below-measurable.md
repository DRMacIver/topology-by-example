---
name: A cardinal bound after attaching lines bounds the original space
kind: transfer
operator: attached-lines
clauses:
  - [~result.below-measurable, arg1.below-measurable]
status: lean
lean: TopologyByExample.BelowMeasurable.of_injective
lean_proof: TopologyByExample.BelowMeasurable.of_injective TopologyByExample.AttachedLines.closedEmbedding.injective
---
## Statement

If the space obtained by [attaching a line](../operators/attached-lines.md)
at every point of $X$ has [cardinality below every measurable
cardinal](../properties/below-measurable.md), then so does $X$.

## Proof

The map $x\mapsto(x,0)$ embeds $X$ in the enlarged space. $\blacksquare$
