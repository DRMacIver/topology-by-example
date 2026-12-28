---
name: 'Point-finite open families'
order: 12
status: lean
lean: TopologyByExample.PengWuPowers.point_finite_power
when: [positive]
---
## Statement

If $n>0$, every indexed point-finite family of open sets in $G_n^k$
has only countably many nonempty members.

## Proof

First consider a hereditarily Lindelöf space with such a family.
For each positive integer $m$ take the subspace of points in exactly
$m$ members. The intersections of $m$ distinctly indexed members
cover it. Choose countably many of these intersections covering
the subspace. A point covered by one belongs to precisely the
$m$ members defining it. Thus only countably many indices occur
on this subspace. Take the union over $m$.

The subspace of $G_n$ consisting of first columns of blocks is
[hereditarily Lindelöf](../values/hereditarily-lindelof.md).
For each $c\in D^k$ the map $w\mapsto (c_i w)_{i<k}$ on this
subspace is continuous. Apply the preceding argument to the
inverse images of the family under each of these countably many
maps. Their images together are [dense](dense.md), so every
nonempty open member is counted. $\blacksquare$
