---
value: true
status: lean
lean: TopologyByExample.CantorIntervals.containsCantorSet
---
Fix a rational $w$ and choose a rational $a(x)<w$ at each $x\in C$.
The section $x\mapsto (x,a(x),w)$ is continuous. Indeed a basic
neighbourhood $B(x,a(x),t,U)$ of its value at $x$ contains the
whole section over $U$, since away from $x$ only the right endpoint
is constrained.

The projection onto $C$ is continuous, since the base point of a
basic neighbourhood can be restricted to any open neighbourhood in
$C$. Thus each of these sections is an embedding. In particular,
taking $a(x)=0$ and $w=1$ gives the required copy. $\blacksquare$
