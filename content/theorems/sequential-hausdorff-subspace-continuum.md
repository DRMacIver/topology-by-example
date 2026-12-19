---
name: A cardinality bound for Hausdorff subspaces of sequential spaces
kind: general
concerns:
  properties: [sequential, t2, density-at-most-c, cardinality-at-most-c]
status: lean
lean: TopologyByExample.SpreadDimension.sequential_subspace
---
## Statement

Let $A$ be a [Hausdorff](../properties/t2.md) subspace of a
[sequential](../properties/sequential.md) space $X$. If $A$ has
[density at most the continuum](../properties/density-at-most-c.md),
then it has [cardinality at most the continuum](../properties/cardinality-at-most-c.md).

## Proof

The closure $C=\overline A$ is sequential. Indeed, a sequentially
closed subset of $C$ is sequentially closed in $X$ since every
limit of a sequence in $C$ belongs to $C$. Thus it is closed in
$X$ and hence in $C$.

A dense subset of $A$ of size at most $\mathfrak c$ is dense in $C$.
Hence there is a [cover of $C$](sequential-cover-by-neighbourhood-intersections.md)
by at most $\mathfrak c$ sets, each meeting no two disjoint open
subsets of $C$.

Each member of this cover contains at most one point of $A$. Otherwise
take disjoint open neighbourhoods in $A$ of two such points. Write them
as the traces on $A$ of two sets open in $C$. Both open sets meet the
same member of the cover, so their intersection is nonempty. This
intersection must meet $A$ by density, a contradiction. $\blacksquare$
