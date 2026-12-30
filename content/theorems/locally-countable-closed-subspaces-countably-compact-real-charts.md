---
name: 'Locally countable closed subspaces of countably compact locally 1-Euclidean spaces'
kind: general
concerns:
  properties: [locally-countable, locally-compact, t2, locally-one-euclidean, countable-spread, hereditarily-separable, countably-compact]
status: lean
lean: TopologyByExample.HalfLineBridges.embedding_iff
references:
  - {source: baillif-non-hausdorff-manifolds, locator: "Examples 6.5 and 6.9, pp. 32–36", note: "related one-dimensional non-Hausdorff manifolds with countably compact subspaces"}
---
## Statement

Let $X$ be a [locally countable](../properties/locally-countable.md)
[Hausdorff](../properties/t2.md) space. The following are equivalent.

* $X$ is [locally compact](../properties/locally-compact.md),
  [countably compact](../properties/countably-compact.md) and has
  [countable spread](../properties/countable-spread.md).
* $X$ embeds as a closed subspace of a countably compact
  [hereditarily separable](../properties/hereditarily-separable.md)
  [locally 1-Euclidean](../properties/locally-one-euclidean.md) space.

## Proof

*Constructing the embedding.* The isolated points form a discrete
subspace, so there are only countably many. Moreover,
[local countability and countable spread imply hereditary separability](countable-spread-locally-countable-implies-hereditarily-separable.md).
The [construction with two circles](locally-countable-closed-copy-real-charts.md)
gives the required embedding, preserving both countable compactness
and hereditary separability.

*Recovering the properties of $X$.* Locally 1-Euclidean spaces have
[half-line charts](locally-one-euclidean-implies-locally-half-line.md)
and hence are [locally compact](locally-half-line-implies-locally-compact.md).
Intersecting compact neighbourhoods with a closed subspace preserves
compactness. A countable open cover of the subspace extends to one of
the whole space by lifting the open sets and adding the complement, so
countable compactness also passes to the subspace. Hereditary
separability passes to all subspaces and
[implies countable spread](hereditarily-separable-implies-countable-spread.md).
$\blacksquare$

If $X$ is nonempty, the surrounding space constructed here is not Hausdorff,
by the [same construction](locally-countable-closed-copy-real-charts.md).
