---
name: 'Shrinking neighbourhoods using compact closures and closed specialisations'
kind: general
concerns:
  properties: [collectionwise-hausdorff, pointwise-countable-type, compact, has-closed-point]
status: lean
lean: TopologyByExample.CollectionwiseHausdorffSpace.shrink_of_type
---
## Statement

Let $X$ be [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
and of [pointwise countable type](../properties/pointwise-countable-type.md).
Suppose each point specialises to a [closed point](../properties/has-closed-point.md)
and every [compact](../properties/compact.md) subset has compact closure.
If $F$ is closed and misses $\overline{\{x\}}$, then $x$ has an
open neighbourhood whose closure misses $F$.

## Proof

Choose a compact set $K$ of countable character containing $x$.
Each $y\in F\cap\overline K$ can be separated from $x$ by disjoint
open neighbourhoods, by separating closed specialisations of the two
points. Compactness of $F\cap\overline K$ now gives an open
neighbourhood $U$ of $x$ with $\overline U\cap F\cap\overline K=\varnothing$.

The closed set $\overline U\cap F$ misses $\overline K$, so
[separation at the compact set](collectionwise-hausdorff-compact-outer-separation.md)
gives an open neighbourhood $V$ of $K$ with
$\overline V\cap\overline U\cap F=\varnothing$.
Then $U\cap V$ works. $\blacksquare$
