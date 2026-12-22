---
name: Partition topologies have discrete Kolmogorov quotients and conversely
kind: transfer
operator: kolmogorov-quotient
clauses:
  - [~arg1.partition-topology, result.discrete]
  - [~result.discrete, arg1.partition-topology]
status: lean
lean: TopologyByExample.QuotientCoverTests.partition_clauses
---
## Statement

A space $X$ has a [partition topology](../properties/partition-topology.md)
if and only if its [Kolmogorov quotient](../operators/kolmogorov-quotient.md)
is [discrete](../properties/discrete.md).

## Proof

Open sets of $X$ are unions of fibres of the quotient map. Thus they
are precisely the inverse images of open sets in the quotient, and
likewise for closed sets. Every open set is therefore closed in $X$
if and only if the same holds in the quotient.

In the latter case every intersection of open sets in the quotient
is closed, hence also open since every closed set is open. The quotient
is T₀, and complements of open sets are open, so each point has an
open neighbourhood excluding any given other point. Intersecting
these neighbourhoods shows that every singleton is open. Conversely,
every open set in a discrete space is closed. $\blacksquare$
