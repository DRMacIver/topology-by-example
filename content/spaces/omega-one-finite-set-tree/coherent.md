---
value: true
status: lean
lean: TopologyByExample.DescendingTree.coherent
---
## Proof

The saturated sets are the upper sets. Write ${\uparrow}x=\{y:x\le y\}$ for the least neighbourhood of $x$. It is compact, since a member of an open cover that contains $x$ contains ${\uparrow}x$. A compact upper set $K$ is covered by the sets ${\uparrow}x$ with $x\in K$, so it is a finite union of them. It is therefore enough to see that each intersection ${\uparrow}x\cap{\uparrow}y$ is compact. If $x\le y$ or $y\le x$, it is ${\uparrow}y$ or ${\uparrow}x$. If $x$ and $y$ are not comparable, it is empty unless $x=v_s$ and $y=v_t$ are vertices. In that case it contains at most the points $e_s$ and $e_t$ (those that exist, as there is no $e_\varnothing$), because a point above two different vertices is the edge point of one of them. $\blacksquare$
