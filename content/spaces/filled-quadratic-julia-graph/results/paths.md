---
name: 'Path connected restrictions of the filled graph'
status: lean
lean: TopologyByExample.isPathConnected_quadraticFilledJuliaGraph_inter_fst
order: 6
---
## Statement

If $A\subseteq M$ is nonempty and path connected and each
$K_c$ over $A$ is path connected, then
$\mathcal K\cap(A\times\mathbb C)$ is nonempty and path connected.

## Proof

The critical point belongs to all these filled sets. Use the
[section argument](../../../theorems/graph-section-paths.md) with
the constant choice of starting point $0$. $\blacksquare$
