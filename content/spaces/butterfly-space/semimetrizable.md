---
value: true
status: lean
lean: TopologyByExample.SatV2.semi_butterfly
---
For an axis point $(x,0)$ let $B_n$ be the bow-tie $\{(x,0)\}\cup W_{1/(n+1)}(x)$. For a point $q=(c,e)$ above the axis
let $B_n(q)$ consist of $q$, the points above the axis within Euclidean distance $1/(n+1)$ of $q$, and the axis points
$(x,0)$ whose bow-tie of size $1/(n+1)$ contains $q$. The relation is symmetric by construction: two points above the axis are
related by a symmetric condition, and for an axis point and a point above it the definition is stated in both
directions. At an axis point the sets $B_n$ are the basic neighbourhoods. At $q$ with $e>0$, an axis point $(x,0)$ whose bow-tie of size $\varepsilon\le1$ contains $q$ satisfies $|c-x|<\varepsilon$ and $e<\varepsilon|c-x|<\varepsilon^2$; thus once $1/(n+1)\le\sqrt{e}$ no axis point belongs to $B_n(q)$, so for large $n$ the ball $B_n(q)$ is simply the open Euclidean ball of radius $1/(n+1)$ around $q$ in the upper half-plane, which is a neighbourhood of $q$ and lies inside any prescribed Euclidean neighbourhood. The space is $T_1$, so it is semimetrizable. $\blacksquare$
