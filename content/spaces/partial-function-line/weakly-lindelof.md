---
value: true
status: lean
lean: TopologyByExample.PartialLine.weaklyLindelof
---
Given an open cover, choose a basic neighbourhood $P(V_x,L(x))$
of each $x$ inside a cover member $U_x$. For each $n$ consider
the ordinary open sets $V_x$ for which the domain of $L(x)$
lies in $[n,\infty)$. By second countability of the ordinary
line choose countably many of these sets covering their union.
Keep the corresponding $U_x$ for all $n$.

To see that the kept sets have dense union, take any basic
neighbourhood $P(W,L(y))$. Choose $n$ above all coordinates
used by $L(y)$. Some $z\in W$ has $A(z)=\{(n,0)\}$, so $V_z$
was among the sets considered for $n$. Thus some selected
$V_x$ contains $z$. The domains of $L(x)$ and $L(y)$ are
disjoint, so their union is a partial function. Take
$t\in V_x\cap W$ with $A(t)=L(x)\cup L(y)$. Then
$t\in U_x\cap P(W,L(y))$, as required. $\blacksquare$
