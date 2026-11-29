---
name: Countable sets of indices have compact closure
status: lean
lean: TopologyByExample.FranklinRajagopalan.isCompact_closure_image_index
order: 6
---
## Statement

For every countable set $A$ of indices, the closure $\overline{A}$ in $X$ is
compact.

## Proof

By the theorem that
[every countable set of indices of a tower is bounded](../../../theorems/tower-countable-sets-bounded.md),
there is an index $\alpha$ with $\beta < \alpha$ for every $\beta \in A$. Then
$A \subseteq D_\alpha$, and $D_\alpha$ is
[compact and closed](basic-sets-compact-clopen.md), so $\overline{A}$ is a closed
subset of $D_\alpha$, hence compact. $\blacksquare$

By contrast, the set of all indices is
[closed and not compact](../compact.md).
