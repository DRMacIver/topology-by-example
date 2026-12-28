---
name: Gδ points reflected by the Katětov extension
kind: transfer
operator: katetov-extension
clauses:
  - [~result.gdelta-points, arg1.gdelta-points]
status: lean
lean: TopologyByExample.KatetovExtension.reflect_gdeltaPoints
---
## Statement

If the [Katětov extension](../operators/katetov-extension.md) of $X$
has [$G_\delta$ points](../properties/gdelta-points.md), so does $X$.

## Proof

Write a singleton in the original copy as a countable intersection
of open sets of the extension. Intersect each of these open sets with
the [original subspace](katetov-extension-embedding.md). $\blacksquare$
