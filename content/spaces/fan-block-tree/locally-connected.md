---
value: false
status: lean
lean: TopologyByExample.FanTree.not_locally_connected
---
The set of all $p_i$ is closed. Indeed it has closed trace on each
star and is eventually avoided by each row based away from $1$,
as in the [diagonal argument](results/diagonal.md). The rows at
$1$ miss it entirely by reduced word length.

Suppose there were a connected open neighbourhood $V$ of $1$ in
its complement. By [row convergence](results/rows.md), $V$ contains
some $q_i$. On deleting $p_i$ the vertices with $D_{p_i}=0$ and
those with $D_{p_i}\ne0$ form a separation. Both parts are open in
the original tree by the [cut-point argument](../../theorems/hyperconnected-block-tree.md).
They satisfy the extra row condition by [eventual constancy of the
coordinate](results/translations.md) and injectivity of the rows.
The two parts contain $q_i$ and $1$ respectively, contradicting
connectedness of $V$. $\blacksquare$
