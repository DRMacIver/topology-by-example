---
name: 'The integer orbit is completely normal Hausdorff and K-analytic with countable π-character and no nontrivial convergent sequence'
order: 6
status: lean
lean: TopologyByExample.ShiftOrbit.profile
---
## Statement

The space $X$ is
[completely normal Hausdorff](../../../properties/completely-normal-hausdorff.md),
[homogeneous](../../../properties/homogeneous.md) and
[K-analytic](../../../properties/k-analytic.md), and it has
[countable π-character](../../../properties/countable-pi-character.md). It
has no
[nontrivial convergent sequence](../../../properties/has-nontrivial-convergent-sequence.md)
and is not
[embeddable in a Euclidean space](../../../properties/embeddable-in-euclidean-space.md).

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
