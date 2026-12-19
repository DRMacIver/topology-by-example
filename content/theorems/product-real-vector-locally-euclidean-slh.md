---
name: Strong local homogeneity of products of real topological vector spaces with locally Euclidean spaces
kind: transfer
operator: product
clauses:
  - [~arg1.real-tvs-topology, ~arg2.regular, ~arg2.locally-euclidean, result.strongly-locally-homogeneous]
  - [~arg1.regular, ~arg1.locally-euclidean, ~arg2.real-tvs-topology, result.strongly-locally-homogeneous]
status: lean
lean: TopologyByExample.HomeoGroups.vector_prod_slh
lean_proof: >-
  ⟨TopologyByExample.HomeoGroups.vector_prod_slh, TopologyByExample.HomeoGroups.prod_vector_slh⟩
---
## Statement

The product of a [real topological vector space](../properties/real-tvs-topology.md)
and a [regular](../properties/regular.md)
[locally Euclidean](../properties/locally-euclidean.md) space is
[strongly locally homogeneous](../properties/strongly-locally-homogeneous.md).

## Proof

Let $E$ be the vector space. Each chart in the other factor gives an
open subset of the product homeomorphic to an open subset of
$E\times\mathbb R^n$ for some $n$. The latter vector space is
[strongly locally homogeneous](real-tvs-topology-implies-strongly-locally-homogeneous.md).
The property passes to open subspaces, since one can take all the
neighbourhoods supporting the homeomorphisms inside the open subspace
and restrict the maps.

As a topological group, $E$ is
[completely regular](admits-group-implies-completely-regular.md).
The product is therefore regular, so the
[open cover criterion](strongly-locally-homogeneous-from-open-cover.md)
gives strong local homogeneity. $\blacksquare$
