---
value: false
status: lean
lean: TopologyByExample.SquareFlaps.not_locallyConnectedSpace
---
Fix $0 < y \le 1$ and let $a = (0,y,0)$. The open neighbourhood $X \setminus E$
of $a$ contains no connected neighbourhood of $a$.

Indeed, every [connected subset of $X \setminus E$ meeting $A$ lies in $A$](results/slopes.md).
But for $n \ge 1$ put $t_n = 1/(n+1/2)$. Since $h(t_n) = 1$, the points
$(t_n,y,t_n y)$ lie on the flaps outside $A$. They converge to $a$, so every
neighbourhood of $a$ meets $X \setminus A$. $\blacksquare$
