---
name: Finite generation of homology in dimension one with Gδ points
kind: implication
hypotheses: [dim-at-most-one, gdelta-points, path-connected, finitely-generated-fundamental-group]
conclusion: finitely-generated-homology
status: lean
lean: TopologyByExample.CurveGdelta.homology_fg
---
## Statement

Let $X$ have [$G_\delta$ points](../properties/gdelta-points.md) and
[$\dim X\le 1$](../properties/dim-at-most-one.md).
If $X$ is [path connected](../properties/path-connected.md) and has
[finitely generated fundamental group](../properties/finitely-generated-fundamental-group.md),
it has [finitely generated total homology](../properties/finitely-generated-homology.md).

## Proof

When $X$ is nonempty, $H_0(X;\mathbb Z)$ is infinite cyclic and
$H_1(X;\mathbb Z)$ is the abelianisation of a finitely generated group.
[Higher integral homology vanishes](gdelta-dimension-one-homology.md).
The empty space has zero ordinary homology in all degrees. $\blacksquare$
