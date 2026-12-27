---
name: 'Proper projection to the parameter plane'
status: lean
lean: TopologyByExample.isProperMap_fst_quadraticFilledJuliaGraph
order: 1
---
## Statement

The map $\mathcal K\to\mathbb C$, $(c,z)\mapsto c$ is proper.

## Proof

For $c$ in a compact set $C$, the bound $|z|\le\max(2,|c|)$
on $K_c$ is uniform. Thus the inverse image of $C$ is
[closed](../locally-compact.md) and bounded in $\mathbb C^2$.
Compact inverse images of compact sets suffice for properness
since the map is continuous and the target locally compact Hausdorff. $\blacksquare$
