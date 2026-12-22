---
value: false
status: lean
lean: TopologyByExample.LadderTree.not_baire
---
For $n\in\mathbb N$ let $D_n$ be the set of all points with more than $n$ terms, including all branches. It is open,
since $[t]\subseteq D_n$ for each node $t\in D_n$, and since the points extending the first $n+1$ terms of a branch all
belong to $D_n$. It is dense, since every nonempty open set contains some $[t]$ and hence nodes of arbitrarily large
length.

The intersection $\bigcap_n D_n$ is the set of all branches. The branches are strictly increasing, so none of them
belongs to the nonempty open set $[(0,0)]$. Thus the intersection is not dense. $\blacksquare$
