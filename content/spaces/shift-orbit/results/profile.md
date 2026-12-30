---
name: 'Complete normality and K-analyticity without convergent sequences'
order: 6
status: lean
lean: TopologyByExample.ShiftOrbit.profile
---
## Statement

The space is completely normal Hausdorff, homogeneous, of
countable π-character and K-analytic. It has no nontrivial
convergent sequence and does not embed in any Euclidean space.

## Proof

The space has a [clopen base](../zero-dimensional.md) and is
[Hausdorff](../submetrizable.md). Every subspace is therefore
regular and countable, hence
[normal](../../../theorems/regular-lindelof-implies-normal.md).
The [π-base](../countable-pi-weight.md) works at every point,
and [translations](../homogeneous.md) act transitively.

Countably many compact singletons cover $X$. To see K-analyticity
directly, enumerate them by the first coordinate of a branch of
Baire space. This gives a locally constant compact-valued cover.

[Extremal disconnectedness](../extremally-disconnected.md)
and Hausdorffness give
[sequential discreteness](../../../theorems/extremally-disconnected-t2-implies-sequentially-discrete.md).
Every convergent sequence is therefore eventually constant. In a
metrizable space this forces all points to be isolated, whereas
$X$ has [none](../has-isolated-point.md). An embedding into a
Euclidean space would induce a metric. $\blacksquare$
