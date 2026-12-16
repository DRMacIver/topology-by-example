---
value: true
status: lean
lean: TopologyByExample.BranchingLine.homogeneous
---
Translating the current time and all switch times by the same constant
moves branches to branches by translations, hence is a homeomorphism.
For each finite set $F\subseteq\mathbb R$, the involution
$$
(t,S)\longmapsto (t,S\mathbin{\triangle}(F\cap(-\infty,t]))
$$
is also a homeomorphism. It carries $b_G$ to $b_{G\mathbin{\triangle} F}$
without changing the parameter, so it is continuous by definition of
the topology.

Taking $F=S$ sends $(t,S)$ to $(t,\varnothing)$, and translation by
$-t$ then sends it to $(0,\varnothing)$. Thus the action is transitive.
$\blacksquare$
