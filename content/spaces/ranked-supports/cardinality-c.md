---
value: true
status: lean
lean: TopologyByExample.RankedSupports.cardinality
---
Encode each label by a function on the finite strings of natural
numbers. Record the countable ordinal at the node with that address,
or an extra symbol if no such node exists. This determines the label,
including the indices of the children at every node. There are
countably many addresses and at most $\mathfrak c$ choices at each,
so there are at most $\mathfrak c$ labels and hence at most that many
points.

Fix a leaf of rank zero. For each $S\subseteq\mathbb N$ use a root
of rank one with child index set $S$ and a copy of this leaf at every
child. The resulting labels are distinct. Each is admitted since its
support has at most one element. Each can in turn be the unique child
of an admitted label of rank two. The singleton supports thus obtained
give $\mathfrak c$ distinct points. $\blacksquare$
