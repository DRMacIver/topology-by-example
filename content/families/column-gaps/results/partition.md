---
name: Partitioning the regions below a scale
order: 11
status: lean
lean: TopologyByExample.ColumnGap.exists_scale_partition
---
## Statement

There is a two-sided gap with finite column sections such that $A_0$
is infinite and $A_\alpha\cup B_\alpha=R_\alpha$ for every
$\alpha<\omega_1$.

## Proof

Apply the [prescribed partition theorem](../../two-sided-gaps/results/prescribed.md).
The complement of $R_\alpha$ is infinite since it contains the graph
of $n\mapsto f_\alpha(n)+1$. Put
$$
O_\alpha=\{(n,m):m<f_\alpha(n)\}.
$$
The difference $R_\alpha\setminus O_\alpha$ is the infinite graph of
$f_\alpha$. For $\beta<\alpha$ we have $f_\beta(n)<f_\alpha(n)$ in all
but finitely many columns. Hence $R_\beta\setminus O_\alpha$ is finite,
since each of the exceptional columns contains only finitely many points
of $R_\beta$.

This gives a gap as required. Each layer at $\alpha$ has finite sections
since it is a subset of $R_\alpha$. $\blacksquare$
