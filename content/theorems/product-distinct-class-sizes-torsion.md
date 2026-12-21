---
name: Torsion homeomorphism groups and finite factors with distinct class sizes
kind: transfer
operator: product
conditions: [arg2.distinct-class-sizes]
clauses:
  - [~arg1.t0, ~arg1.torsion-homeomorphism-group, ~arg2.finite, result.torsion-homeomorphism-group]
status: lean
lean: TopologyByExample.ClassSize.torsion_prod
lean_proof: "fun _ _ _ ↦ TopologyByExample.ClassSize.torsion_prod c1"
---
## Statement

Let $X$ be [T₀](../properties/t0.md) with
[torsion homeomorphism group](../properties/torsion-homeomorphism-group.md).
Suppose $Y$ is finite and distinct classes of topologically
indistinguishable points in $Y$ have distinct sizes. Then the
homeomorphism group of $X\times Y$ is torsion.

## Proof

Write $y\sim z$ for topological indistinguishability. The class of
$(x,y)$ is $\{x\}\times[y]$. Every homeomorphism $h$ preserves class
sizes, so the second coordinate of $h(x,y)$ is indistinguishable from
$y$. Write $f_y(x)$ for its first coordinate.

Each $f_y$ is a homeomorphism of $X$. Indeed, the corresponding
map for $h^{-1}$ is inverse to $f_y$, since resetting the second
coordinate to $y$ between applications of $h$ and $h^{-1}$ preserves
the indistinguishability class, and hence the first coordinate. Both
maps are continuous by composition with the inclusion of a slice and
the projection.

By induction $h^k(x,y)\sim(f_y^k(x),y)$. Take $N$ to be the product
of positive periods of the finitely many $f_y$. Then $h^N$ preserves
the first coordinate and acts on each fibre by a permutation of $Y$.
Consequently $h^{N\cdot |Y|!}$ is the identity. $\blacksquare$
