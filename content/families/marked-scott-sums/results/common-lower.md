---
name: Common lower bounds in the tower
status: lean
lean: TopologyByExample.MarkedScottSum.common_lower
order: 3
---
## Statement

Any two elements of $P_A$ have a common lower bound.

## Proof

Coding a constant sequence with centre $x$ gives the support $L_n(x)$
at depth $n+1$. Thus two supports can be written $L_n(x)$ and $L_n(y)$
at a common depth. Take a code with centre $x$, zeroth term $y$ and
all subsequent terms $x$. Its support at depth $n+1$ is their union.

For each marked branch, the longer of the two isolating lengths works
for the union. Hence the union belongs to $P_A$ and is a lower bound
in reverse inclusion. $\blacksquare$
