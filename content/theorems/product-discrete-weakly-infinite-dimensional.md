---
name: Discrete sums of copies of a weakly infinite-dimensional space
kind: transfer
operator: product
clauses:
  - [~arg1.discrete, ~arg2.weakly-infinite-dimensional, result.weakly-infinite-dimensional]
status: lean
lean: TopologyByExample.WeaklyInfiniteDimensionalSpace.discrete_prod
lean_proof: "fun h k ↦ by let := h; let := k; exact TopologyByExample.WeaklyInfiniteDimensionalSpace.discrete_prod"
---
## Statement

The [product](../operators/product.md) of a [discrete](../properties/discrete.md)
space $I$ and a [weakly infinite-dimensional](../properties/weakly-infinite-dimensional.md)
space $Y$ is weakly infinite-dimensional.

## Proof

Restrict the sequence of pairs of disjoint closed sets to each clopen
copy $\{i\}\times Y$ and choose partitions there with empty intersection.
For each index in the sequence, take the union of the partitions over
$i$. This gives a partition since openness and closedness can both be
tested on each copy. The intersection is empty on each copy, hence empty
in the product. $\blacksquare$
