---
name: 'Convergence of the children'
order: 5
status: lean
lean: TopologyByExample.FibrePatches.Forest.tendsto
---
## Statement

In the [recursive system](branches.md), the children of $x$
converge to $x$ in $X$.

## Proof

Every child $c_n$ belongs to the retained part of its own patch,
hence to $P_x$. The codes $p(c_n)$ converge to $p(x)$ because
the clopen sets $V_n$ shrink to $p(x)$. The
[coordinate description](coordinates.md) gives convergence in $P_x$. $\blacksquare$
