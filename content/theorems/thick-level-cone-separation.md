---
name: Separation properties of thick level cones
kind: transfer
operator: thick-level-cone
clauses:
  - [~arg1.t2, result.t2]
  - [~result.t2, arg1.t2]
  - [~arg1.urysohn, result.urysohn]
  - [~result.urysohn, arg1.urysohn]
  - [~arg1.semiregular, result.semiregular]
  - [~result.semiregular, arg1.semiregular]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.LevelCone.semiregularSpace_iff
lean_proof: "⟨(TopologyByExample.LevelCone.t2Space_iff (L := TopologyByExample.ThickLevels) (X := X)).2, (TopologyByExample.LevelCone.t2Space_iff (L := TopologyByExample.ThickLevels) (X := X)).1, (TopologyByExample.LevelCone.t25Space_iff (L := TopologyByExample.ThickLevels) (X := X)).2, (TopologyByExample.LevelCone.t25Space_iff (L := TopologyByExample.ThickLevels) (X := X)).1, (TopologyByExample.LevelCone.semiregularSpace_iff (L := TopologyByExample.ThickLevels) (X := X)).2, (TopologyByExample.LevelCone.semiregularSpace_iff (L := TopologyByExample.ThickLevels) (X := X)).1⟩"
---
## Statement

Let $X$ be a nonempty space. The [thick level cone](../operators/thick-level-cone.md) $\Lambda^+(X)$ is [Hausdorff](../properties/t2.md) if and only if $X$ is, it is [Urysohn](../properties/urysohn.md) if and only if $X$ is, and it is [semiregular](../properties/semiregular.md) if and only if $X$ is.

## Proof

The space $S^+$ has all three properties, by the fourth and fifth facts in the [description of the cone](../operators/thick-level-cone.md). If $\Lambda^+(X)$ is Hausdorff or Urysohn, so is its subspace $X\times\{y\}$, which is a copy of $X$. If $\Lambda^+(X)$ is semiregular, so is its open subspace $X\times S^+$, and hence [so is $X$](product-semiregular-reflection.md).

For the converses, note first that for every $n$ the points $(x,y)$ with $\ell(y)\le 2n-1$ form a closed set $F_n$ of $\Lambda^+(X)$, since the complement is a basic neighbourhood of the apex, and that the points with $\ell(y)\ge 2n+1$ form with the apex a closed set $G_n$. A point $(x,y)$ is in the interior of $F_n$ for $2n>\ell(y)+1$, and the apex is in the interior of $G_n$. So a point and the apex have disjoint closed neighbourhoods.

Let $p$ and $q$ be distinct points of $X\times S^+$. If $X$ is Hausdorff, they have disjoint neighbourhoods in the open subspace $X\times S^+$. If $X$ is Urysohn, they have neighbourhoods with disjoint closures in $X\times S^+$. We can take these inside some $F_n$, because each point has a neighbourhood contained in some $F_n$. Then their closures in $X\times S^+$ are closed in $\Lambda^+(X)$ too, because the apex is not in the closure of $F_n$.

Now let $X$ be semiregular. Each basic neighbourhood of the apex contains some $G_n$, and so it contains the interior of the closure of the interior of $G_n$, which is a neighbourhood of the apex. The [product](product-semiregular.md) $X\times S^+$ is semiregular. Let $U$ be a neighbourhood in $\Lambda^+(X)$ of a point $p$ of $X\times S^+$. Then $p$ has a neighbourhood $V$ inside $U$ and some $F_n$ such that the interior of the closure of $V$ in $X\times S^+$ is contained in $U$. The closure of $V$ is the same in $\Lambda^+(X)$, and so is its interior, since $X\times S^+$ is open. $\blacksquare$
