---
name: "A countable topology excludes infinite discrete subspaces"
kind: implication
hypotheses: [countably-many-open-sets]
conclusion: no-infinite-discrete-subspace
status: lean
lean: TopologyByExample.NoInfiniteDiscreteSubspace.of_countablyManyOpenSets
---
## Statement

A space with [countably many open sets](../properties/countably-many-open-sets.md)
has [no infinite discrete subspace](../properties/no-infinite-discrete-subspace.md).

## Proof

If $D$ is a discrete subspace, every subset of $D$ is the intersection
of $D$ with an open set of the space. An infinite $D$ has uncountably
many subsets, so the topology would have to be uncountable. $\blacksquare$
