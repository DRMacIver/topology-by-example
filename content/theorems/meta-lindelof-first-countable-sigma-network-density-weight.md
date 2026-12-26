---
name: Bounding weight in a first countable meta-Lindelöf space with a σ-locally finite network
kind: implication
hypotheses: [first-countable, meta-lindelof, sigma-locally-finite-network, density-at-most-c]
conclusion: weight-at-most-c
status: lean
lean: TopologyByExample.NetworkSize.weight_of_meta
---
## Statement

Every [first countable](../properties/first-countable.md)
[meta-Lindelöf](../properties/meta-lindelof.md) space with a
[σ-locally finite network](../properties/sigma-locally-finite-network.md)
and [density at most $\mathfrak c$](../properties/density-at-most-c.md)
has [weight at most $\mathfrak c$](../properties/weight-at-most-c.md).

## Proof

As in the [T₀ case](meta-lindelof-t0-sigma-network-density-cardinality.md),
every open cover has a subcover of size at most $\mathfrak c$. Thus the
network has size at most $\mathfrak c$, and the points of the space
give at most $\mathfrak c$ different lists of network members containing
them. Points with the same list have exactly the same neighbourhoods.

For each list that occurs, take a countable open neighbourhood base at
one point giving that list. The union of these bases is a base for the
space of size at most $\mathfrak c$. $\blacksquare$
