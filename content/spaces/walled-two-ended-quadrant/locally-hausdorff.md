---
value: true
status: lean
lean: TopologyByExample.WalledQuadrant.locallyHausdorff
---
Every point of the open quadrant $A$ can be separated from any
other point of $A$ by disjoint Euclidean neighbourhoods in $A$.
For $(x,y)\in A$, choose a natural number $N>\max(x,y)$. The open
set $[0,N)\times[0,N)$ contains $(x,y)$ and misses both
[strip neighbourhoods](index.md) $U_N$ and $V_N$. Thus $(x,y)$
can also be separated from either end.

The complements of $\{c\}$ and $\{r\}$ are open by the defining
conditions on $W$. Each contains at most one end, so each is Hausdorff.
Together they cover $W$. $\blacksquare$
