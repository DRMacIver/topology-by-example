---
name: A collectionwise normal countably paracompact surface failing shrinking
status: lean
lean: TopologyByExample.RudinDiagonal.example_of_not_ch
axioms: [~ch]
order: 5
---
## Statement

If the [continuum hypothesis](../../../axioms/ch.md) fails, this
surface is [collectionwise normal](../../../properties/collectionwise-normal.md),
[countably paracompact](../../../properties/countably-paracompact.md)
and [locally modelled on Euclidean half-spaces](../../../properties/locally-euclidean-half-space.md).
It has a [$G_\delta$-diagonal](../../../properties/gdelta-diagonal.md)
and fails [shrinking](../../../properties/shrinking.md).

## Proof

The surface is [normal Hausdorff](../normal-hausdorff.md) with
[countable extent](../countable-extent.md), hence
[collectionwise normal](../../../theorems/countable-extent-normal-hausdorff-implies-collectionwise-normal.md).
Its [plane charts](../locally-n-euclidean.md) can be restricted to
open discs and placed inside the open half-plane.
[Countable paracompactness](../countably-paracompact.md) and the
[$G_\delta$-diagonal](../gdelta-diagonal.md) hold unconditionally.
The [shrinking equivalence](../shrinking.md) gives the negative
conclusion when CH fails. $\blacksquare$
