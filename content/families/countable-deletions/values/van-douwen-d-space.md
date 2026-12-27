---
property: van-douwen-d-space
value: true
when: [hereditarily-lindelof]
status: lean
lean: TopologyByExample.CountableDeletion.d_space
---
It suffices that $X$ be Lindelöf. Given a neighbourhood assignment
$N$ on $X'$, choose for each $x$ an open neighbourhood $V_x$ in $X$
with $V_x\setminus N(x)$ countable. Choose a countable set $I$ such
that the sets $V_x$ for $x\in I$ cover $X$. Then
$$
D=I\cup\bigcup_{x\in I}(V_x\setminus N(x))
$$
is countable. It is [closed](countable-sets-closed.md) and discrete
in $X'$ since every subset of $D$ is closed. The sets $N(x)$ for
$x\in I$ cover all points outside $D$, and each $y\in D$ lies in
$N(y)$. $\blacksquare$
