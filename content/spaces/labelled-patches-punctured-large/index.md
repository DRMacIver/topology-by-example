---
name: 'Nonseparable Cantor patches with punctured lattice labels'
family: labelled-cantor-patches
hypothesis: [rich, label-nonregular, label-submetrizable, large-sample, many-isolated]
hypothesis_phrase: 'the patches are rich, the labels are submetrizable and fail regularity, and a carrier with $\mathfrak c$ isolated points contains a separable subspace with a discrete subset of size $\mathfrak c$'
order: 4
witness:
  Y: TopologyByExample.RoyLattice.Point
  D: TopologyByExample.FibrePatches.whole TopologyByExample.RoyLattice.Point
witness_proofs:
  rich: 'TopologyByExample.FibrePatches.scheduled_rich TopologyByExample.RoyLattice.Point'
  label-nonregular: 'TopologyByExample.FibrePatches.label_nonregular'
  label-submetrizable: 'TopologyByExample.RoyLattice.submetrizable_point'
  large-sample: 'TopologyByExample.FibrePatches.whole_large TopologyByExample.RoyLattice.Point'
  many-isolated: 'TopologyByExample.FibrePatches.whole_many TopologyByExample.RoyLattice.Point'
example: 'the whole scheduled space with punctured lattice labels'
example_name: 'the punctured lattice patch space'
construction: base
lean:
  module: TopologyByExample.Spaces.FibrePatchResults
forms:
  subject: a nonseparable Cantor patch space with punctured lattice labels
---
## Definition

Use [Roy's lattice subspace](../roy-lattice-subspace/index.md)
as the label space. It is [submetrizable](../roy-lattice-subspace/submetrizable.md),
hence Urysohn. It [fails semiregularity](../roy-lattice-subspace/semiregular.md)
and so [fails regularity](../../theorems/regular-implies-semiregular.md).

In a rich system of [labelled Cantor patches](../../families/labelled-cantor-patches/index.md)
take a carrier with $\mathfrak c$ isolated points and a separable
subspace containing a discrete set of size $\mathfrak c$.
The entire space of the [scheduled construction](../../families/labelled-cantor-patches/results/realisations.md)
has these properties.

## Description

The carrier [fails the countable chain condition](../../families/labelled-cantor-patches/values/countable-chain-condition.md)
and so is [nonseparable](../../theorems/separable-implies-countable-chain-condition.md).
It has a [regular $G_\delta$ diagonal](../../families/labelled-cantor-patches/results/regular-diagonal.md)
and its [square has countable extent](../../families/labelled-cantor-patches/results/square.md).

The carrier admits a
[separable metrizable compression](../../families/labelled-cantor-patches/values/separable-compression.md).
It is [countably metacompact](../../families/labelled-cantor-patches/values/countably-metacompact.md),
yet fails [countable paracompactness](../../families/labelled-cantor-patches/values/not-countably-paracompact.md)
and [normality](../../families/labelled-cantor-patches/values/not-normal.md).
