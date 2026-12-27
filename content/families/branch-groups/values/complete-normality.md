---
property: completely-normal
value: false
when: [large]
status: lean
lean: TopologyByExample.ThinBranch.large_not_complete
---
Split the singleton supports into a set $A$ of size $\aleph_1$
and the remainder $D$. These are separated sets since the
[singleton supports](spread.md) form a discrete subspace.

Given open neighbourhoods of $A$ and $D$, take at each of their
points a countable test refining its side. The tests on the
$A$ side together use at most $\aleph_1$ nodes. As
$|I|=2^{\mathfrak c}>\aleph_1$, choose a singleton in $D$
outside these tests. Choose a singleton in $A$ outside its test.
Their [sum](group.md) belongs to both neighbourhoods. $\blacksquare$
