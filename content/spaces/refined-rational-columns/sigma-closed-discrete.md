---
value: true
status: lean
lean: TopologyByExample.RefinedRationalColumns.sigmaClosedDiscrete
---
The set of apexes is closed because the columns are open. It is
discrete because $U(a,\mathbb N)$ meets it only at $p_a$.

For each $y\in Y$ take the row $D_y=\{(i,y):i\in\mathbb R\}$.
Each column meets this row in a single point, so the row is discrete
and relatively closed in each column. At $p_a$, take
$S=\{n:n>e(y)\}$. This cofinite set belongs to $\mathcal F$ and
$U(a,S)$ misses $D_y$. Thus each row is closed in $X$.
The countably many rows and the set of apexes cover $X$.
$\blacksquare$

In particular $X$ is [$T_1$](../../theorems/sigma-closed-discrete-implies-t1.md).
