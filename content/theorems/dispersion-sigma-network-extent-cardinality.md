---
name: Counting points using a countable dispersion set and a σ-locally finite network
kind: implication
hypotheses: [has-countable-dispersion-set, sigma-locally-finite-network, ~closed-discrete-continuum]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.NetworkSize.cardinality_of_dispersion
---
## Statement

Let $X$ have a [countable dispersion set](../properties/has-countable-dispersion-set.md)
and a [σ-locally finite network](../properties/sigma-locally-finite-network.md).
If $X$ has [no closed discrete subset of size $\mathfrak c$](../properties/closed-discrete-continuum.md),
then $X$ has [cardinality at most $\mathfrak c$](../properties/cardinality-at-most-c.md).

## Proof

Fix a countable dispersion set $E$. Its complement is totally
disconnected and hence [T₁](totally-disconnected-implies-t1.md).
Given an open cover of $X$, choose one member for each point of
$E$. The closed set $C$ left uncovered lies in $X\setminus E$, so
it is T₁ and inherits a σ-locally finite network by restriction.
It is therefore a
[D-space](t1-sigma-locally-finite-network-implies-van-douwen-d-space.md).
Assign to each point of $C$ the trace of a covering set containing
it. There is a closed discrete subset of $C$ whose assigned sets
cover $C$. This subset is closed discrete in $X$ as well, so the
original cover has a subcover of size at most $\mathfrak c$.

As in the [D-space density bound](d-space-sigma-network-extent-density.md),
it follows that the network has size at most $\mathfrak c$. Each
point belongs to only countably many network members. Two points
of $X\setminus E$ with the same list belong to exactly the same
open sets, so coincide. There are at most
$\mathfrak c^{\aleph_0}=\mathfrak c$ lists, and $E$ is countable.
$\blacksquare$
