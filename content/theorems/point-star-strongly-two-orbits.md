---
name: Stars of strongly 2-homogeneous spaces have finitely many orbits
kind: transfer
operator: point-star
conditions: [arg1.nontrivial]
clauses:
  - [~arg1.strongly-2-homogeneous, result.finitely-many-orbits]
status: lean
lean: TopologyByExample.PointStar.finitelyManyOrbits
lean_proof: "fun h ↦ by let := h; exact TopologyByExample.PointStar.finitelyManyOrbits"
---
## Statement

Suppose that $X$ has at least two points and is
[strongly 2-homogeneous](../properties/strongly-2-homogeneous.md).
Its [star of pointed copies](../operators/point-star.md) has
[finitely many homeomorphism orbits](../properties/finitely-many-orbits.md).

## Proof

Write $(n,p,x)$ for the point $x$ on the branch indexed by $(n,p)$.
For any permutation $\sigma$ of $\mathbb N$ and homeomorphism $h$
of $X$, fix the hub and send
$$
(n,p,x)\longmapsto(\sigma(n),h(p),h(x)).
$$
This carries each branch homeomorphically to another branch and
preserves the marks in both directions. Hence it is a homeomorphism.
For distinct $a,b\in X$, the orbit of $(0,a,b)$ contains every
unmarked branch point. The orbit of $(0,a,a)$ contains every marked
point since $h$ can send $a$ to any prescribed point. Together with
the hub these two representatives meet every orbit. $\blacksquare$
