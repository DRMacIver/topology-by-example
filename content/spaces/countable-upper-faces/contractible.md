---
value: true
status: lean
lean: TopologyByExample.CountableUpperFaces.contractibleSpace
---
Let $g(S)=S\cup\{0\}$. This map preserves inclusion and is continuous.
For $f$ equal to the identity or to the constant map with value
$\{0\}$, define $H(S,0)=f(S)$ and $H(S,t)=g(S)$ for $0<t\leq 1$.
Since $f(S)\subseteq g(S)$, for every open set $U$ one has
$$
H^{-1}(U)=
(f^{-1}(U)\times[0,1])\cup(g^{-1}(U)\times(0,1]).
$$
This set is open in $X\times[0,1]$. Thus both maps are homotopic
to $g$, and hence to each other. $\blacksquare$
