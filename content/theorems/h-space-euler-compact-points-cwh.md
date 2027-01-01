---
name: 'Vanishing Euler characteristic with compact point closures in collectionwise Hausdorff T₀ spaces'
kind: implication
hypotheses: [compact-point-closures, finite-dimensional, path-connected, h-space, semilocally-contractible, '~rationally-acyclic', collectionwise-hausdorff, t0]
conclusion: euler-characteristic-zero
status: lean
lean: TopologyByExample.HSpaceEuler.closures
lean_proof: >-
  TopologyByExample.HSpaceEuler.closures h5 h6
  (TopologyByExample.CompactPointClosures.simplex_cwh h1)
---
## Statement

Let $X$ be a [finite-dimensional](../properties/finite-dimensional.md),
[path connected](../properties/path-connected.md),
[semilocally contractible](../properties/semilocally-contractible.md)
[H-space](../properties/h-space.md) with [compact point closures](../properties/compact-point-closures.md).
Suppose $X$ is [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md) and [$T_0$](../properties/t0.md).
If $X$ is not [rationally acyclic](../properties/rationally-acyclic.md),
then its [Euler characteristic is zero](../properties/euler-characteristic-zero.md).

## Proof

Every point [specialises to a closed point](compact-point-closures-closed-specialisations.md).
Collectionwise Hausdorffness separates a closed point from a closed
discrete set missing it. Adjoin the point to the set, expand to
pairwise disjoint open neighbourhoods and unite those belonging to
the original set.
A standard simplex is compact and metrisable, hence sequential.
Thus the [closure of its image is compact](compact-closures-of-sequential-images.md).

The union $K$ of the closures of the images of finitely many
simplices is compact and closed. For any open neighbourhood
assignment choose finitely many of its sets covering $K$ and add
$X\setminus K$. Refine to multiplicity at most $\dim X+1$ and discard
the sets assigned to $X\setminus K$. The remaining sets still cover
$K$, as required in the [Euler characteristic criterion](h-space-euler-bounded-refinements.md). $\blacksquare$
