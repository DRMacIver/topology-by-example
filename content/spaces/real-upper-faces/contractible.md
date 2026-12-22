---
value: true
status: lean
lean: TopologyByExample.UpperSetFinsetReal.contractibleSpace
---
The map $g(S)=S\cup\{0\}$ is continuous since it preserves inclusion.
Both the identity and the constant map with value $\{0\}$ lie
pointwise below $g$.

For either of these maps $f$, put $H(S,0)=f(S)$ and $H(S,t)=g(S)$
for $0<t\le 1$. For an open $U$ the inclusion $f^{-1}(U)\subseteq
g^{-1}(U)$ gives
$$
H^{-1}(U)=(f^{-1}(U)\times[0,1])\cup(g^{-1}(U)\times(0,1]),
$$
which is open. Thus both maps are homotopic to $g$, and hence to
one another. $\blacksquare$
