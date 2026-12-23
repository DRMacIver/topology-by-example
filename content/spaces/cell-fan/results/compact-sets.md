---
name: Compact sets
order: 2
status: lean
lean: TopologyByExample.CellLadders.compact_shape
---
## Statement

For every compact subset $K$ of the [space](../index.md) there are finite sets $F\subseteq\omega_1$ and
$E\subseteq\mathbb N^3$ with $K\subseteq\{p\}\cup A(F)\cup E$.

## Proof

Suppose that $D\subseteq K\cap\mathbb N^3$ meets every $A_\alpha$ in a finite set. The complement of $D$ is then open,
so $D$ is compact. Its points are isolated, so it is finite. By condition 2 of the [definition](../index.md) the set
$(K\cap\mathbb N^3)\setminus A(F)$ is finite for some finite $F$. $\blacksquare$
