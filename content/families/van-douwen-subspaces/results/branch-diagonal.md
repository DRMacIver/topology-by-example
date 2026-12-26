---
name: The diagonal of a branch with its label
order: 4
status: lean
lean: TopologyByExample.VanDouwen.isClosed_diag_piece
---
## Statement

For each $A\in\mathcal A$, the set $\{(x,x):x\in P_A\}$ is closed
in $X\times X$.

## Proof

The square $P_A\times P_A$ is closed. For any two distinct points
of $P_A$, at least one, say $z$, differs from $L(A)$. The closed set
$$
\big(P_A\setminus\{z\}\big)^2\cup\{(z,z)\}
$$
contains the diagonal of $P_A$ and omits the given pair. Indeed,
$P_A\setminus\{z\}$ is subbasic closed and $X$ is
[$T_1$](../../../spaces/van-douwen-space/t1.md).
Thus no off-diagonal pair lies in the closure. $\blacksquare$
