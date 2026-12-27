---
name: 'Homogeneous exactly in the Cantor case'
status: lean
lean: TopologyByExample.homogeneousSpace_frontier_markedMandelbrotSet_iff
order: 13
---
## Statement

$\partial M_z$ is homogeneous if and only if $M_z$ is totally disconnected.

## Proof

When $M_z$ is totally disconnected the [Cantor criterion](cantor.md)
identifies the space with a product of two-element groups. Its
translations act transitively.

For $z=0$ the ordinary Mandelbrot boundary [has a cut point](../../../spaces/mandelbrot-boundary/has-cut-point.md).
A [compact homogeneous space has no cut points](../../../theorems/compact-homogeneous-implies-no-cut-point.md).

If $z\ne0$ an [exterior point](../../marked-mandelbrot-sets/results/patches.md)
has singleton component. Homogeneity would carry this component
to every other component, giving total disconnectedness. By the [component correspondence](components.md) this also gives total disconnectedness of $M_z$. $\blacksquare$
