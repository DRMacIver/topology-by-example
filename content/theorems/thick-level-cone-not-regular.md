---
name: Thick level cones are not regular
kind: transfer
operator: thick-level-cone
clauses:
  - [~result.regular]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.LevelCone.not_regularSpace
lean_proof: "TopologyByExample.LevelCone.not_regularSpace (L := TopologyByExample.ThickLevels) (X := X)"
---
## Statement

The [thick level cone](../operators/thick-level-cone.md) over a nonempty space is not [regular](../properties/regular.md).

## Proof

Let $x\in X$ and let $y\in S^+$ have level $0$. The points of level $0$ form an open set $U$ of $\Lambda^+(X)$. Suppose that $(x,y)$ has a closed neighbourhood $V\subseteq U$. Then the set $W$ of all $z\in S^+$ with $(x,z)\notin V$ is open and contains all points of positive level. By the third fact in the [description of the cone](../operators/thick-level-cone.md), $y$ is in the closure of $W$. But the points $z$ with $(x,z)\in V$ form a neighbourhood of $y$ disjoint from $W$, a contradiction. $\blacksquare$
