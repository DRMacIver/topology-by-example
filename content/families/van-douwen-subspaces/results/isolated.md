---
name: Non-isolated points of non-dense subspaces
order: 3
when: [nondense]
status: lean
lean: TopologyByExample.VanDouwen.finite_nonisolated_of_not_dense
---
## Statement

If $S$ is not dense in $X$, only finitely many points of $S$ are
non-isolated in $S$.

## Proof

Use a [finite cover](finite-cover.md) by $P_A$ with $A\in\mathcal F$.
If $x\in S$ differs from every $L(A)$ for $A\in\mathcal F$, each
$P_A\setminus\{x\}$ is still subbasic closed. The complement of
their union meets $S$ exactly at $x$. Thus only the finitely many
labels can be non-isolated. $\blacksquare$
