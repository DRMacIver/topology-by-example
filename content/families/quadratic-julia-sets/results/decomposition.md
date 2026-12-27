---
name: 'Decomposing subcontinua of locally connected Julia sets'
status: lean
lean: TopologyByExample.hereditarilyDecomposableSpace_juliaSet
order: 18
when: [locally-connected]
---
## Statement

If $J_c$ is locally connected, each of its nondegenerate subcontinua
is the union of two proper subcontinua.

## Proof

[All connected subsets](hereditary.md) are locally connected, hence
in particular all subcontinua. Use the
[decomposition criterion](../../../theorems/locally-connected-subcontinua-decompose.md). $\blacksquare$
