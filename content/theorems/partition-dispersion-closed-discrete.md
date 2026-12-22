---
name: A large closed discrete set from a countable dispersion set
kind: implication
hypotheses: [partition-topology, has-countable-dispersion-set, ~cardinality-less-than-c]
conclusion: closed-discrete-continuum
status: lean
lean: TopologyByExample.PartitionTopologySpace.closedDiscreteContinuum_of_dispersion
---
## Statement

Let $X$ be a [partition space](../properties/partition-topology.md) of
cardinality at least $\mathfrak c$. If $X$ has a
[countable dispersion set](../properties/has-countable-dispersion-set.md),
it has a [closed discrete subset of cardinality at least $\mathfrak c$](../properties/closed-discrete-continuum.md).

## Proof

Every nonsingleton block meets the dispersion set, so there are only
countably many such blocks. Each is
[countable](partition-dispersion-locally-countable.md). Removing their
union leaves a set of the same cardinality as $X$. It is discrete since
each of its points is isolated, and closed since its complement is a
union of blocks. $\blacksquare$
