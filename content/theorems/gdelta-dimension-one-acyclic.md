---
name: Acyclicity in dimension one with Gδ points
kind: implication
hypotheses: [dim-at-most-one, gdelta-points, path-connected, trivial-first-homology, ~empty-space-property]
conclusion: acyclic
status: lean
lean: TopologyByExample.CurveGdelta.acyclic
---
## Statement

Let $X$ have [$G_\delta$ points](../properties/gdelta-points.md) and
[$\dim X\le 1$](../properties/dim-at-most-one.md).
If $X$ is [nonempty](../properties/empty-space-property.md) and
[path connected](../properties/path-connected.md) with
[trivial first homology](../properties/trivial-first-homology.md),
it is [acyclic](../properties/acyclic.md).

## Proof

Reduced homology in degree zero vanishes by nonempty path connectedness.
Degree one vanishes by hypothesis, and
[all higher groups vanish](gdelta-dimension-one-homology.md) by the
dimension and point assumptions. $\blacksquare$
