---
name: The one-point compactification of Nyikos’s diamond Dowker space is scattered
kind: general
status: lean
axioms: [diamond]
lean: TopologyByExample.NyikosDowker.scattered_onePoint
concerns:
  spaces: [nyikos-diamond-dowker]
  operators: [one-point-compactification]
  properties: [scattered]
---
## Statement

Assume [diamond](../axioms/diamond.md). The
[one-point compactification](../operators/one-point-compactification.md)
of [Nyikos’s diamond Dowker space](../spaces/nyikos-diamond-dowker/index.md)
is [scattered](../properties/scattered.md).

## Proof

Let $Y$ be a nonempty subspace. If it consists only of $\infty$, that
point is isolated in $Y$. Otherwise its intersection with the original
space is nonempty, so has an isolated point by
[scatteredness](../spaces/nyikos-diamond-dowker/scattered.md). This
intersection is open in $Y$, so the point is isolated in $Y$ too.
$\blacksquare$
