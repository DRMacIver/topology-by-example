---
name: A large dense cofinite subspace gives a contraction
kind: general
concerns: {properties: [has-cofinite-topology, contractible]}
status: lean
lean: TopologyByExample.CommonLimit.contractible_of_dense_cofinite
---
## Statement

Suppose $X$ has a dense subspace $S$ with the
[cofinite topology](../properties/has-cofinite-topology.md)
and $|S|$ is at least the [compact partition number](compact-partition-number.md).
Then $X$ is [contractible](../properties/contractible.md).

## Proof

A proper closed set in $X$ cannot contain $S$, so its intersection
with $S$ is a proper closed subset of $S$ and hence finite.
The inclusion $S\to X$ therefore gives a
[curve tending to every point](compact-partitions-common-limits.md).
Running it backwards from infinity
[contracts the identity](common-limit-map-contraction.md). $\blacksquare$
