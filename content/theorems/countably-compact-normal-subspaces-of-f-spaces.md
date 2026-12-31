---
name: A cardinal bound for countably compact normal subspaces of F-spaces
kind: general
concerns:
  properties: [countably-compact, normal, functionally-hausdorff, f-space]
status: lean
lean: TopologyByExample.ExtremalTree.power_p_le_of_fSpace
---
## Statement

Let $K$ be an infinite [countably compact](../properties/countably-compact.md)
[normal](../properties/normal.md) subspace of a
[functionally Hausdorff](../properties/functionally-hausdorff.md)
[F-space](../properties/f-space.md). Then
$$
|K|\ge 2^{\mathfrak p},
$$
where $\mathfrak p$ is the
[pseudo-intersection number](../axioms/pseudo-intersection-number-continuum.md).

## Proof

Take a [sequence in $K$ whose disjoint parts have disjoint closures](functionally-hausdorff-f-space-separated-sequence.md)
in the ambient space. Its disjoint parts still have disjoint closures in $K$.

Every subset of Cantor space of size below $\mathfrak p$ is a
[$Q$-set](q-sets-below-pseudointersection.md). Apply the
[cardinal bound from small $Q$-sets](small-q-sets-and-normal-spaces.md)
with $\kappa=\mathfrak p$.

For the bounds on $\mathfrak p$ used here, countably many sets with the
strong finite intersection property admit an infinite pseudo-intersection
by choosing distinct points in successive finite intersections. On the
other hand a nonprincipal ultrafilter on $\mathbb N$ has size at most
$\mathfrak c$ and admits no infinite pseudo-intersection. Indeed, split
any proposed one into two infinite pieces. The ultrafilter contains
the first piece or its complement, and either choice misses infinitely
many points of the proposed pseudo-intersection. $\blacksquare$
