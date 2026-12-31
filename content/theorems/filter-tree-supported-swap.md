---
name: 'Two points of an open set in a filter tree are interchanged by an involution supported there'
kind: general
concerns: {properties: [strongly-locally-homogeneous, bihomogeneous, homogeneous]}
status: lean
lean: TopologyByExample.FilterTree.supported_swap
---
## Statement

Let $T(\mathcal F)$ be a [filter tree](filter-tree-monotonically-normal.md)
where the filter contains the complement of every singleton.
Any two points in an open set $U$ can be interchanged by a
homeomorphism whose square is the identity and which fixes every
point outside $U$.

## Proof

For distinct $s,t\in U$, take stars inside $U$ about them,
each omitting the other centre. These are disjoint since
intersecting stars contain one another's centre in at least one
direction. Intersect their sets of labels so the resulting clopen
stars use the same allowed set $A$.

Exchange the stars by replacing prefix $s$ with $t$ and vice
versa. This matches their centres and identifies corresponding
child cones by the same prefix replacement. Neighbourhoods at
either centre use arbitrary filter members contained in $A$,
and neighbourhoods inside a child cone preserve the same label
sets. Thus the exchange is continuous. Extend it by the identity
on the clopen complement. For equal points the identity suffices. $\blacksquare$
