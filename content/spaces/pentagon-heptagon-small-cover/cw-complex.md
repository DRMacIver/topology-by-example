---
value: true
status: lean
lean: TopologyByExample.PolygonCover.cw
---
A clique uses at most two consecutive vertices in each polygon.
Write a label $(a,b,c,d)$ as $a+2b+4c+8d$. The nonzero sums
formed from one label or two adjacent labels in the pentagon are
$$
1,2,3,5,6,10,11,15.
$$
For the heptagon they are $4,7,8,9,12,13,14$.
The two lists are disjoint and no two neighbours have equal
labels. Thus the labels on any clique are independent.
In particular no nonidentity element of $G$ fixes a point of $K$,
since all coordinates where it acts by $-1$ would have to vanish.
The [cubical decomposition](../../theorems/cubical-graph-cw.md)
gives a finite CW structure on $X$. $\blacksquare$
