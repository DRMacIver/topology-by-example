---
name: Avoiding a countable set of pseudo-unstable points at once
kind: general
concerns:
  properties: [compact, metrizable]
status: lean
lean: TopologyByExample.UnstablePoint.pseudoAvoids_countable
---
## Statement

Let $S$ be a nonempty countable set of
[pseudo-unstable points](pseudo-unstable-point-criterion.md) in a
compact metric space $X$. Then a single pseudo-deformation off $S$
exists.

## Proof

Enumerate $S$ as a sequence, allowing repetitions. Each singleton is
closed and has a pseudo-deformation off it. Apply the
[countable union theorem](pseudo-avoidance-countable-unions.md)
to these singletons. $\blacksquare$
