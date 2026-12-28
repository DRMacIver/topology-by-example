---
name: 'Size, density and weight'
order: 5
status: lean
lean: TopologyByExample.RankedSupports.Mixed.sizes
---
## Statement

The cardinality, density and weight of $Y_k$ all equal $\mathfrak c$.

## Proof

A label is determined by the set of finite addresses in its tree
and a countable ordinal at each address. This gives at most
$\mathfrak c$ labels. Already at rank one there are $\mathfrak c$
admitted labels. Choose a fixed leaf of rank zero and use it as the
child at each index in a nonempty subset of $\mathbb N$. The index
sets distinguish the labels even though all have the same support.

Index the coordinates by pairs $(j,d)$, where $d$ is admitted in
factor $j$. The remaining coordinates are identically zero.
There are $\mathfrak c$ such pairs and hence a base of cardinality
at most $\mathfrak c$ given by finite restrictions. Each support
is countable, giving at most $\mathfrak c$ points.

Every finite set of admitted labels is a support. Put the labels
below a root of higher rank and use finiteness to satisfy the
sparsity test. Thus every coordinate takes the value one somewhere.
The supports of a dense set must cover all coordinates. A union of
fewer than $\mathfrak c$ countable sets has cardinality less than
$\mathfrak c$, proving the lower bound on density and consequently
on the other two cardinals. $\blacksquare$
