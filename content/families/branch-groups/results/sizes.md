---
name: 'Size, density, spread and network weight'
order: 5
status: lean
lean: TopologyByExample.ThinBranch.sizes
---
## Statement

The cardinality, density, spread and network weight of $G$ are
all $\max(|I|,|B|)$.

## Proof

There are $|I|$ finite strings. Counting finite sums of generators
gives the upper bound on cardinality, hence on all four invariants.
The [singleton supports](supports.md) and the infinite paths from
$B$ form two discrete subspaces, since testing the whole support
positively isolates a point among its peers. These give the lower
bound on spread.

For each point in either subspace, some point of any dense set must
contain its support. By the [support bounds](supports.md), each
point contains at most countably many singletons and only finitely
many whole paths. Since $I$ is uncountable, this gives the lower
bound on density, hence also on network weight. $\blacksquare$
