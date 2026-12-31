---
name: 'Weight of countable-dimensional hereditarily Lindelöf spaces under a partition principle'
kind: implication
hypotheses: [hereditarily-lindelof, countable-dimensional]
conclusion: weight-at-most-c
axioms: [continuum-partition]
status: lean
lean: TopologyByExample.ContinuumPartition.dimensional
lean_proof: "@TopologyByExample.ContinuumPartition.dimensional X t h1 a1 h2"
---
## Statement

Assume the [partition principle at the continuum](../axioms/continuum-partition.md).
Every [countable-dimensional](../properties/countable-dimensional.md)
[hereditarily Lindelöf](../properties/hereditarily-lindelof.md) space has
[weight at most the continuum](../properties/weight-at-most-c.md).

## Proof

Write $X$ as a union of countably many zero-dimensional subspaces.
Each is regular and hereditarily Lindelöf, so the
[regular case](continuum-partition-regular-weight.md) supplies a base of
size at most $\mathfrak c$. Every relatively open set in that subspace
is Lindelöf, hence a countable union of members of its base. There are
at most $\mathfrak c^{\aleph_0}=\mathfrak c$ choices.

Each open set of $X$ is determined by its traces on the subspaces.
Counting sequences once more gives at most $\mathfrak c$ open sets in
all. $\blacksquare$
