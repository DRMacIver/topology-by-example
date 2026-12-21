---
name: Stars of finite spaces have finitely many orbits
kind: transfer
operator: point-star
clauses:
  - [~arg1.finite, result.finitely-many-orbits]
status: lean
lean: TopologyByExample.PointStar.finitelyManyOrbits_of_finite
lean_proof: "fun h ↦ by let := h; exact TopologyByExample.PointStar.finitelyManyOrbits_of_finite"
---
## Statement

If $X$ is [finite](../properties/finite.md), its
[star of pointed copies](../operators/point-star.md) has
[finitely many homeomorphism orbits](../properties/finitely-many-orbits.md).

## Proof

Fix the hub and permute the natural numbers indexing the branches,
leaving each marked point and each coordinate in $X$ unchanged.
This respects the open sets in both directions. Thus the hub and the
points on branches indexed by $(0,p)$ for $p\in X$ meet every orbit.
There are at most $1+|X|^2$ such points. $\blacksquare$
