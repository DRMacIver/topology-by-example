---
name: 'Separable Cantor patches with punctured lattice labels'
family: labelled-cantor-patches
hypothesis: [rich, label-nonregular, label-submetrizable, large-sample, sampled]
hypothesis_phrase: 'the patches are rich, the labels are submetrizable and fail regularity, and a countable sample has closure containing a discrete set of size $\mathfrak c$'
order: 3
witness:
  Y: TopologyByExample.RoyLattice.Point
  D: TopologyByExample.FibrePatches.sampled TopologyByExample.RoyLattice.Point
witness_proofs:
  rich: 'TopologyByExample.FibrePatches.scheduled_rich TopologyByExample.RoyLattice.Point'
  label-nonregular: 'TopologyByExample.FibrePatches.label_nonregular'
  label-submetrizable: 'TopologyByExample.RoyLattice.submetrizable_point'
  large-sample: 'TopologyByExample.FibrePatches.sampled_large TopologyByExample.RoyLattice.Point'
  sampled: 'TopologyByExample.FibrePatches.sampled_sample TopologyByExample.RoyLattice.Point'
example: 'the sample closure with punctured lattice labels'
example_name: 'the punctured lattice sample closure'
construction: base
lean:
  module: TopologyByExample.Spaces.FibrePatchResults
forms:
  subject: a separable Cantor patch space with punctured lattice labels
---
## Definition

Use [Roy's lattice subspace](../roy-lattice-subspace/index.md)
as the label space. It is [submetrizable](../roy-lattice-subspace/submetrizable.md),
hence Urysohn. It [fails semiregularity](../roy-lattice-subspace/semiregular.md)
and so [fails regularity](../../theorems/regular-implies-semiregular.md).

In the rich system of [labelled Cantor patches](../../families/labelled-cantor-patches/index.md),
take the closure of a countable set, requiring it to contain a
discrete subset of size $\mathfrak c$. The
[scheduled construction](../../families/labelled-cantor-patches/results/realisations.md) gives such a
carrier as the closure of the points above the reserved dense set.

## Description

The carrier is [separable](../../families/labelled-cantor-patches/values/separable.md) and
[fails complete normality](../../families/labelled-cantor-patches/values/completely-normal.md).
It has a [regular $G_\delta$ diagonal](../../families/labelled-cantor-patches/results/regular-diagonal.md)
and its [square has countable extent](../../families/labelled-cantor-patches/results/square.md).

The carrier admits a
[separable metrizable compression](../../families/labelled-cantor-patches/values/separable-compression.md).
It is [countably metacompact](../../families/labelled-cantor-patches/values/countably-metacompact.md),
yet fails [countable paracompactness](../../families/labelled-cantor-patches/values/not-countably-paracompact.md)
and [normality](../../families/labelled-cantor-patches/values/not-normal.md).
