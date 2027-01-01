---
name: 'Vanishing Euler characteristic with compact point closures in pseudonormal spaces with a torsion homeomorphism group'
kind: implication
hypotheses: [compact-point-closures, finite-dimensional, path-connected, h-space, semilocally-contractible, '~rationally-acyclic', pseudonormal, torsion-homeomorphism-group]
conclusion: euler-characteristic-zero
status: lean
lean: TopologyByExample.HSpaceEuler.closures
lean_proof: >-
  TopologyByExample.HSpaceEuler.closures h5 h6
  (TopologyByExample.CompactPointClosures.simplex_pseudo h1
    TopologyByExample.CompactPointClosures.fibres_torsion)
---
## Statement

Let $X$ be a [finite-dimensional](../properties/finite-dimensional.md),
[path connected](../properties/path-connected.md),
[semilocally contractible](../properties/semilocally-contractible.md)
[H-space](../properties/h-space.md) with [compact point closures](../properties/compact-point-closures.md).
Suppose $X$ is [pseudonormal](../properties/pseudonormal.md) and the [homeomorphism group](../properties/torsion-homeomorphism-group.md) is a torsion group.
If $X$ is not [rationally acyclic](../properties/rationally-acyclic.md),
then its [Euler characteristic is zero](../properties/euler-characteristic-zero.md).

## Proof

Every permutation of a class of indistinguishable points extends by the
identity to a homeomorphism, since it preserves each open set.
An infinite class would admit a permutation of infinite order by
shifting a sequence indexed by $\mathbb Z$ and fixing all remaining
points. Thus each class is finite.
The image of every singular simplex is compact and so has
[compact closure](pseudonormal-countable-classes-compact-closures.md).

The union $K$ of the closures of the images of finitely many
simplices is compact and closed. For any open neighbourhood
assignment choose finitely many of its sets covering $K$ and add
$X\setminus K$. Refine to multiplicity at most $\dim X+1$ and discard
the sets assigned to $X\setminus K$. The remaining sets still cover
$K$, as required in the [Euler characteristic criterion](h-space-euler-bounded-refinements.md). $\blacksquare$
