---
name: Counting points in a T₀ meta-Lindelöf space with a σ-locally finite network
kind: implication
hypotheses: [t0, meta-lindelof, sigma-locally-finite-network, density-at-most-c]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.NetworkSize.cardinality_of_meta
---
## Statement

Every [T₀](../properties/t0.md) [meta-Lindelöf](../properties/meta-lindelof.md)
space with a [σ-locally finite network](../properties/sigma-locally-finite-network.md)
and [density at most $\mathfrak c$](../properties/density-at-most-c.md)
has [cardinality at most $\mathfrak c$](../properties/cardinality-at-most-c.md).

## Proof

Every open cover has a subcover of size at most $\mathfrak c$. Indeed,
take a point-countable open refinement. Each nonempty member meets a
fixed dense set of size at most $\mathfrak c$, so there are at most
$\mathfrak c\cdot\aleph_0=\mathfrak c$ such members. For each, choose a
member of the original cover containing it.

For each locally finite family in the network, cover the space by
open sets meeting only finitely many members of that family. Taking a
subcover as above shows that the family has size at most $\mathfrak c$.
The whole network therefore has size at most $\mathfrak c$.

Each point belongs to only countably many network members. Points in
exactly the same members belong to exactly the same open sets, so
they coincide by T₀. Thus there are at most
$\mathfrak c^{\aleph_0}=\mathfrak c$ points. $\blacksquare$
