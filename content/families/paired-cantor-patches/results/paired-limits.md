---
name: 'Coincident labels on a countable list'
order: 14
when: [rich]
status: lean
lean: TopologyByExample.TwinPatches.Carrier.lists
---
## Statement

For a rich system there is a list $(d_i)$ in $K$ such that
for any labels $c_i\in C$ there are two sequences of indices
$i_j,k_j$ for which $d_{i_j},d_{k_j}$ converge to distinct points
of $K$ but $c_{i_j},c_{k_j}$ converge to the same code.

## Proof

Take a [sample](sampling.md) of $K$ whose projections are
dense in $p[K]$. Because the fibres have at most two points,
this image is uncountable. Give every row the same list of
sample points with the prescribed labels. Richness supplies the
sequences converging to the two twins, which belong to $K$ by
closedness. $\blacksquare$
