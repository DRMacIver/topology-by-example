---
name: Path components of groups under either one-dimensional compact test
kind: general
concerns:
  properties: [admits-topological-group-structure, t2, finite-fundamental-group, weak-hausdorff, dim-at-most-one, unique-sequential-limits, has-countable-dispersion-set]
  spaces: [circle]
status: lean
lean: TopologyByExample.CurveRank.group_component_circle
---
## Statement

Let $G$ be a [Hausdorff](../properties/t2.md)
[topological group](../properties/admits-topological-group-structure.md)
of [dimension at most one](../properties/dim-at-most-one.md) or with a
[countable dispersion set](../properties/has-countable-dispersion-set.md).
If some fundamental group is nontrivial, every path component is
homeomorphic to the [circle](../spaces/circle/index.md).

## Proof

Hausdorffness gives both weak Hausdorffness and uniqueness of sequential
limits. Thus there is a [continuous injection](curve-no-circle-trivial-fundamental.md)
$e:S^1\to G$. For $x\in G$ the translate $e_x(t)=xe(1)^{-1}e(t)$ is
an embedding through $x$. If a path $p$ joins $x$ to $y$, the maps
$e_{p(s)}$ give a homotopy between $e_x$ and $e_y$. Their
[images agree](curve-homotopic-circle-rigidity.md), so $y$ belongs to
the image of $e_x$. This image is itself path connected and hence
equals the path component of $x$. $\blacksquare$
