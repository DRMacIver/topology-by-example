---
name: Bounding weight in first countable D-spaces with a σ-locally finite network
kind: implication
hypotheses: [first-countable, sigma-locally-finite-network, van-douwen-d-space, ~closed-discrete-continuum]
conclusion: weight-at-most-c
status: lean
lean: TopologyByExample.NetworkSize.weight_of_extent
---
## Statement

Let $X$ be a [first countable](../properties/first-countable.md)
[D-space in the sense of van Douwen](../properties/van-douwen-d-space.md)
with a [σ-locally finite network](../properties/sigma-locally-finite-network.md).
If $X$ has [no closed discrete subspace of size $\mathfrak c$](../properties/closed-discrete-continuum.md),
then $X$ has [weight at most $\mathfrak c$](../properties/weight-at-most-c.md).

## Proof

Given an open cover, assign to each point a member containing it.
Some closed discrete set has its assigned members covering $X$. This
set has size less than $\mathfrak c$, since every subset of a closed
discrete set is closed discrete.

As in the [network counting argument](meta-lindelof-first-countable-sigma-network-density-weight.md),
the subcover bound gives at most $\mathfrak c$ different neighbourhood
filters. Taking a countable open neighbourhood base for each one yields
a base of size at most $\mathfrak c$. $\blacksquare$
