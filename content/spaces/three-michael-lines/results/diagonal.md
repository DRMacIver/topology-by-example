---
name: Using all the labels
status: lean
lean: TopologyByExample.PowerThreshold.not_lindelof
order: 3
---
## Statement

For every nonempty countable $J$, the power $X_J^J$ is not
[Lindelöf](../../../properties/lindelof.md).

## Proof

Write $(i,r)$ for the point with real coordinate $r$ in summand $i$.
The set
$$
D=\{((i,r))_{i\in J}:r\in\mathbb R\}
$$
is closed. Requiring the label at $i$ to equal $i$ is a closed
condition. So is equality of the real coordinates, since the real
projection is continuous and the usual real line is Hausdorff.

For each $r$ at least one summand isolates $r$. If $r$ belongs to
$E_i$, use summand $i$, and if it belongs to no block, use any
summand. Prescribing that one coordinate isolates the tuple in $D$.
Thus $D$ is an uncountable closed discrete subspace, which is
impossible in a Lindelöf space. $\blacksquare$
