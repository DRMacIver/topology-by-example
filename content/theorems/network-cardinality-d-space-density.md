---
name: A density bound on the size of collectionwise Hausdorff D-spaces with a σ-locally finite network
kind: implication
hypotheses: [sigma-locally-finite-network, t0, collectionwise-hausdorff, van-douwen-d-space, density-at-most-c]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.SigmaLocallyFiniteNetwork.mk_le_of_density
---
## Statement

Let $X$ be a [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[T₀](../properties/t0.md) [D-space](../properties/van-douwen-d-space.md)
with a [σ-locally finite network](../properties/sigma-locally-finite-network.md).
If $X$ has [density at most $\mathfrak c$](../properties/density-at-most-c.md),
then $X$ has [cardinality at most $\mathfrak c$](../properties/cardinality-at-most-c.md).

## Proof

Choose a dense set $S$ of size at most $\mathfrak c$.
For each closed discrete $D\subseteq X$, take pairwise disjoint open
neighbourhoods of its points. Choosing a point of $S$ in each gives
an injection $D\to S$. Thus $|D|\leq\mathfrak c$.
Every singleton closure contains a closed point by the
[neighbourhood assignment argument](network-cardinality-d-space-extent.md).
The [network cardinal bound](network-cardinality-closed-points.md)
now gives $|X|\leq\mathfrak c$. $\blacksquare$
