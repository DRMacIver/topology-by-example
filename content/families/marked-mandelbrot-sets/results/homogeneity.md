---
name: 'Homogeneous exactly in the Cantor case'
status: lean
lean: TopologyByExample.homogeneousSpace_markedMandelbrotSet_iff
order: 14
---
## Statement

$M_z$ is homogeneous if and only if $M_z$ is totally disconnected.

## Proof

When $M_z$ is totally disconnected the [Cantor criterion](cantor.md)
identifies the space with a product of two-element groups. Its
translations act transitively.

For $z=0$ the ordinary Mandelbrot set [has a cut point](../../../spaces/mandelbrot-set/has-cut-point.md).
A [compact homogeneous space has no cut points](../../../theorems/compact-homogeneous-implies-no-cut-point.md).

If $z\ne0$ an [exterior point](patches.md)
has singleton component. Homogeneity would carry this component
to every other component, giving total disconnectedness. $\blacksquare$
