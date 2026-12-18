---
name: Locally countable Baire spaces with open orbits have a partition topology
kind: implication
hypotheses: [open-orbits, locally-countable, baire]
conclusion: partition-topology
status: lean
lean: TopologyByExample.OpenOrbitsSpace.partition_of_baire_locallyCountable
---
## Statement

A [locally countable](../properties/locally-countable.md)
[Baire](../properties/baire.md) space with
[open homeomorphism orbits](../properties/open-orbits.md) has a
[partition topology](../properties/partition-topology.md).

## Proof

Each orbit is open, so it contains a nonempty countable open set $U$.
As $U$ is nonmeagre, some $p\in U$ has
$\operatorname{int}\overline{\{p\}}\ne\varnothing$. This interior
must meet $\{p\}$, so it contains $p$. Homeomorphisms preserve this
property, and hence every $x$ in the orbit lies in the interior of
$\overline{\{x\}}$.

Every closed set contains the closure of each of its points, so it
is a neighbourhood of each of its points. Thus every closed set is open
and, by complementation, every open set is closed. $\blacksquare$
