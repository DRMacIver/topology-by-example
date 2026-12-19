---
value: true
status: lean
lean: TopologyByExample.TwoEndedSpines.subparacompact
---
Partition the space into $P$, the set of private ends and the
sets $\bigcup_x F_{x,n,k}$ for $(n,k)\in\mathbb Z\times\mathbb N$.
These sets are closed. In particular, removing a fixed fibre
coordinate from one level on every spine leaves both tails
intact and removes at most one fibre per layer.

Fix an open cover. For each part $A$ construct one open refinement.
If $A=P$, choose a single cover member containing $P$. Otherwise,
on each spine choose a cover member meeting $A$ there and intersect
it with that open spine. It covers the whole intersection of $A$
with the spine, since that intersection is a singleton or a fibre.
In either case add all original cover members with $A$ removed.
Each point of $A$ belongs to exactly one member of this refinement.
Enumerating the parts gives the required sequence. $\blacksquare$
