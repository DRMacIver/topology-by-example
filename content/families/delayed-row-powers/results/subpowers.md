---
name: 'Powers of subspaces'
order: 8
status: lean
lean: TopologyByExample.DelayedRows.Construction.subpowers
---
## Statement

Every countable power of every subspace of $X_C^J$ is
hereditarily Lindelöf.

## Proof

For $A\subseteq X_C^J$ and $K$ countable, the natural map embeds
$A^K$ into $X_C^{K\times J}$. This power is
[hereditarily Lindelöf](../values/hereditarily-lindelof.md)
since $K\times J$ is countable. $\blacksquare$
