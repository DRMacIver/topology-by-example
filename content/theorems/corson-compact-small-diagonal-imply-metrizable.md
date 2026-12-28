---
name: 'Corson compacta with a small diagonal'
kind: implication
hypotheses: [corson-compact, small-diagonal]
conclusion: metrizable
status: lean
lean: TopologyByExample.SmallDiagonal.metrizable_of_corson
---
## Statement

Every [Corson compact](../properties/corson-compact.md) space with a
[small diagonal](../properties/small-diagonal.md) is
[metrizable](../properties/metrizable.md).

## Proof

Regard the space $X$ as a compact subspace of $\mathbb R^\Gamma$
in which every point has countable support. For each pair of
distinct points put
$$
D(x,y)=\{\gamma\in\Gamma:x(\gamma)\ne y(\gamma)\}.
$$
These sets are countable. Take a maximal family $S$ of off-diagonal
pairs whose sets $D(x,y)$ are pairwise disjoint. Such a family
exists by Zorn's lemma, since a union along a chain retains
pairwise disjointness.

For each $\gamma$, the open set of pairs differing in coordinate
$\gamma$ contains at most one pair in $S$. These open sets cover
the deleted square, so $S$ is
[countable](compact-small-diagonal-locally-countable-pairs.md).

The countable set $A=\bigcup_{(x,y)\in S}D(x,y)$ meets every
$D(x,y)$ for $x\ne y$, by maximality. Hence the projection
to $\mathbb R^A$ is a continuous injection and so an embedding
by compactness. $\blacksquare$
