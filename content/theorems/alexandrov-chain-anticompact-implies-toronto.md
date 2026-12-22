---
name: Anticompact linear orders with their upper sets as open sets are Toronto spaces
kind: implication
hypotheses: [hereditarily-connected, t0, alexandrov, anticompact]
conclusion: toronto
status: lean
lean: TopologyByExample.ChainSpace.torontoSpace_of_anticompact
---
## Statement

An [anticompact](../properties/anticompact.md), [hereditarily
connected](../properties/hereditarily-connected.md), [Alexandrov](../properties/alexandrov.md),
[T₀](../properties/t0.md) space is [Toronto](../properties/toronto.md).

## Proof

The space $X$ [is a linear order whose open sets are the upper
sets](alexandrov-chain-linear-order.md). For each $x$ the set $\{y:y\ge x\}$ is compact, since
any open set containing $x$ contains it. So it is finite. Thus $X$ with its order reversed has
finite initial segments.

*A linear order $L$ with finite initial segments $\{y:y\le x\}$ is finite or isomorphic to
$\mathbb{N}$.* The map sending $x$ to the number of elements less than $x$ is strictly
increasing. Its image is a subset of $\mathbb{N}$, and every infinite subset of $\mathbb{N}$ is
isomorphic to $\mathbb{N}$.

If $X$ is finite, its only subset of the same cardinality is $X$. If $X$ is infinite, then $X$
and each of its infinite subsets, with the order reversed, are isomorphic to $\mathbb{N}$. So
every infinite subset is isomorphic to $X$. The subspace topology on a subset consists of its
upper sets, so the isomorphism is a homeomorphism. $\blacksquare$
