---
name: 'Compact neighbourhoods'
order: 5
status: lean
lean: TopologyByExample.LadderSystems.Data.isCompact_cell
---
## Statement

Each $U(i,k)$ and each singleton of a node is compact.

## Proof

An open cover of $U(i,k)$ has a member containing $p_i$.
By [convergence](convergence.md) this leaves only finitely many
nodes to cover. A singleton is compact. $\blacksquare$
