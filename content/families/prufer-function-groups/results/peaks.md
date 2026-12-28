---
name: 'A discrete family of peak functions'
order: 8
status: lean
lean: TopologyByExample.PrueferFunction.peak_discrete
---
## Statement

For $a\in A$ put $h(s)=\max(0,1-|s|)$ and define
$$
p_a(x,t)=h((x-a)/t)\quad(t>0),\qquad
p_a([b,s])=
\begin{cases}
 h(s)&b=a,\\
 0&b\ne a.
\end{cases}
$$
These functions form a discrete subspace of $G_A$, with one
function for each centre.

## Proof

*Continuity.* On the upper half-plane the formula is continuous.
In the chart at $a$ it becomes $h(s)$ at every height. In the
chart at $b\ne a$ the open condition $t<|b+st-a|$ holds along the
entire boundary of that chart. Here $p_a$ vanishes, since the slope
from $a$ has absolute value greater than one at every positive height
satisfying the condition.

*Discreteness.* At the vertical point $[a,0]$ only $p_a$ is nonzero
among these functions. Thus they are distinct and each is isolated
in the family by one open condition. $\blacksquare$
