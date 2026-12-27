---
name: 'Three consecutive terms'
status: lean
lean: TopologyByExample.escapeConfiguration_homotopy
order: 30
---
## Statement

For each $n\ge0$, the map from $\mathcal E$ to
[ordered triples](../../ordered-plane-triples/index.md) sending
$(c,z)$ to $(z_n,z_{n+1},z_{n+2})$ has a continuous section
up to homotopy.

## Proof

In [shape and affine coordinates](../../ordered-plane-triples/results/coordinates.md)
the first two entries are the ratio of successive displacements
and the direction of the first displacement. The ratio is
$z_n+z_{n+1}$. Apply the [chord section](chords.md) to these two
entries. The resulting triple has the original shape and direction.
Linear interpolation in the log scale and translation coordinates
deforms it back to the input triple. $\blacksquare$
