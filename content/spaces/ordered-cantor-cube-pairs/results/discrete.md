---
name: 'There is a closed discrete subspace of cardinality at least $2^{\mathfrak c}$'
status: lean
lean: TopologyByExample.OrderedCantorPairs.Cube.tips
order: 1
---
## Statement

The [space](../index.md) has a closed discrete subspace of cardinality at least $2^{\mathfrak c}$.

## Proof

Every subset of the new points is closed since its complement contains $K$. So the set of new points is closed and discrete. There are at least $2^{\mathfrak c}$ new points, since for every $a\in K$ we can choose $b\ne a$ and take $p_{ab}$. $\blacksquare$
