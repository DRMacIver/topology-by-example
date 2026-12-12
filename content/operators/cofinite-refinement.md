---
name: Cofinite refinement
arity: 1
lean: "TopologyByExample.CofiniteRefinement {arg1}"
notation: 'R({arg1})'
phrase: "the cofinite refinement of {arg1}"
---
## Definition

The **cofinite refinement** $R(X)$ has the same points as $X$.
A basis consists of all sets $U\setminus F$ with $U$ open in $X$
and $F$ finite. Indeed, these sets cover $X$ and the intersection
of two of them is obtained by intersecting the open sets and taking
the union of the finite sets.

This is the least topology containing the original topology and
the cofinite topology. Equivalently, it is the least finer
[T₁ topology](../theorems/cofinite-refinement-t1.md).
If $X$ is already T₁, the topology is unchanged.

## Notes

The identity $R(X)\to X$ is a continuous bijection. The two spaces
have exactly the same [compact subsets](../theorems/cofinite-refinement-compact.md).
They also agree on [local compactness](../theorems/cofinite-refinement-locally-compact.md)
and [core compactness](../theorems/cofinite-refinement-core-compact.md).

A homeomorphism $f:X\to Y$ carries $U\setminus F$ to
$f[U]\setminus f[F]$, hence induces a homeomorphism $R(X)\to R(Y)$.
Thus the homeomorphism group of $X$ embeds as an abstract group in that of $R(X)$ by
keeping each permutation unchanged.
