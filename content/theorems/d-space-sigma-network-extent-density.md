---
name: A density bound for D-spaces with a σ-locally finite network
kind: implication
hypotheses: [van-douwen-d-space, sigma-locally-finite-network, ~closed-discrete-continuum]
conclusion: density-at-most-c
status: lean
lean: TopologyByExample.NetworkSize.density_of_extent
---
## Statement

Let $X$ be a [D-space](../properties/van-douwen-d-space.md) with a
[σ-locally finite network](../properties/sigma-locally-finite-network.md).
If $X$ has [no closed discrete subset of size $\mathfrak c$](../properties/closed-discrete-continuum.md),
then $X$ has [density at most $\mathfrak c$](../properties/density-at-most-c.md).

## Proof

Given an open cover, assign to each point a member containing it.
The D-space property gives a closed discrete set whose assigned
members cover the space. Thus every open cover has a subcover of
size at most $\mathfrak c$.

In each locally finite layer of the network, take an open cover
by sets meeting only finitely many members of the layer. A subcover
of size at most $\mathfrak c$ meets every nonempty member, so the
layer has size at most $\mathfrak c$. This also bounds the size of
the whole network. Choosing one point from each nonempty network
member gives a dense set of size at most $\mathfrak c$. $\blacksquare$
