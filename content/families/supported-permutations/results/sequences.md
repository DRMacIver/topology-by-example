---
name: 'Sequences and embeddings in Σ-products'
order: 13
status: lean
lean: TopologyByExample.PointwisePerm.Data.sequences
---
## Statement

The following conditions on $G$ are equivalent.

1. Every member of $G$ has countable support.
2. $G$ embeds in a $\Sigma$-product of first countable spaces.
3. $G$ is a $W$-space.
4. $G$ is Fréchet–Urysohn.
5. $G$ is sequential.
6. $G$ has countable tightness.

## Proof

*Countable supports imply the topological conditions.* Take the
pointwise embedding into the product of copies of the discrete
set $I$, with base point the identity map. The support condition
puts its image in the $\Sigma$-product. By the [coordinate
strategy](../../../theorems/sigma-products-first-countable-w-space.md)
any such embedding yields the $W$ property. Playing replies from
a set accumulating at the target gives a sequence from it
converging to the target. Hence the space is Fréchet–Urysohn,
and therefore sequential. Sequential spaces have countable
tightness, since the union of the closures of all countable
subsets of any given set is sequentially closed.

*Countable tightness implies countable supports.* Apply the
[tightness formula](tightness.md) with $\lambda=\aleph_0$. $\blacksquare$
