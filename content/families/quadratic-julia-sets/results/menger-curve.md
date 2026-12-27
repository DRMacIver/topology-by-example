---
name: 'No homotopy domination of the Menger curve'
status: lean
lean: TopologyByExample.not_homotopic_id_mengerCurve_juliaSet
order: 33
---
## Statement

For the Menger curve $P$ there are no continuous maps $f:P\to J_c$
and $g:J_c\to P$ with $gf$ homotopic to the identity of $P$.

## Proof

The coordinate map $z\mapsto(\operatorname{Re}z,\operatorname{Im}z)$
embeds $J_c$ in the plane. Apply the [planar obstruction](../../../spaces/menger-curve/results/planar-homotopy.md). $\blacksquare$
