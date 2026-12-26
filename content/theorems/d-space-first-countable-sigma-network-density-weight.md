---
name: A density bound on weight in first countable collectionwise Hausdorff D-spaces with a σ-locally finite network
kind: implication
hypotheses: [first-countable, sigma-locally-finite-network, collectionwise-hausdorff, van-douwen-d-space, density-at-most-c]
conclusion: weight-at-most-c
status: lean
lean: TopologyByExample.NetworkSize.weight_of_collectionwiseHausdorff
---
## Statement

Let $X$ be a [first countable](../properties/first-countable.md)
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[D-space in the sense of van Douwen](../properties/van-douwen-d-space.md)
with a [σ-locally finite network](../properties/sigma-locally-finite-network.md).
If $X$ has [density at most $\mathfrak c$](../properties/density-at-most-c.md),
then $X$ has [weight at most $\mathfrak c$](../properties/weight-at-most-c.md).

## Proof

Choose a dense set $S$ of size at most $\mathfrak c$. Every closed
discrete subspace has size at most $\mathfrak c$, since we can choose
pairwise disjoint open neighbourhoods of its points and each one
contains a different member of $S$.

Given any open cover, assign to each point a member containing it.
The members assigned to some closed discrete set cover $X$, so at most
$\mathfrak c$ members suffice. The [network counting argument](meta-lindelof-first-countable-sigma-network-density-weight.md)
then gives a base of size at most $\mathfrak c$. $\blacksquare$
