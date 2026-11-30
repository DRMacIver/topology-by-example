---
name: The diagonal converges to both limits
status: lean
lean: TopologyByExample.TwoLimitLattice.tendsto_diag
order: 2
---
## Statement

The sequence $(0, 0), (1, 1), (2, 2), \dots$ converges to $c$, and it converges to $r$.

## Proof

Every neighbourhood of $c$ contains a basic neighbourhood $U_N$, which contains $(n, n)$ for every
$n \ge N$, since $(n, n) \in C_n$. So the sequence converges to $c$. In the same way $V_N$ contains
$(n, n) \in R_n$ for every $n \ge N$, so the sequence converges to $r$. $\blacksquare$
