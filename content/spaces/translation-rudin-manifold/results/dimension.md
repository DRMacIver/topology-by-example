---
name: Covering dimension and zero-dimensional pieces
status: lean
lean: TopologyByExample.ChartDimension.Rudin.Translated.calculation
order: 7
---
## Statement

For [the surface with translations](../index.md), the lower subspace
$B$ has covering dimension one and the whole surface has covering
dimension two. Exactly three zero-dimensional subspaces are needed
to cover the surface.

## Proof

The [dimension calculation for the original atlas](../../rudin-manifold/results/dimension.md)
uses only the ordinary upper square, the lower fibres with countable
support in each chart, the continuous collapse map, and the
[normality and trace properties](../normal-hausdorff.md).
These all hold for the translated atlas. The new changes of height
are homeomorphisms of the whole interval, so a chart still embeds its
central fibre and has countable lower support.

In particular the lower subspace is a closed $G_\delta$ with
[dimension at most one](../../../theorems/countable-traces-dimension-one.md)
and contains a nonconstant path. The ordinary upper square gives
the lower bound of two on the full dimension and rules out a cover
by two zero-dimensional sets. Its three zero-dimensional pieces
[can be matched](../../../theorems/zero-dimensional-pieces-closed-gdelta.md)
with the two lower pieces, repeating one lower piece. $\blacksquare$
