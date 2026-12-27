---
name: 'Nonseparable Cantor patches with upper lattice labels'
family: labelled-cantor-patches
hypothesis: [rich, label-nonregular, label-obstruction, large-sample, many-isolated]
hypothesis_phrase: 'the patches are rich, the labels are neither regular nor submetrizable, and a carrier with $\mathfrak c$ isolated points contains a separable subspace with a discrete subset of size $\mathfrak c$'
order: 6
witness:
  Y: TopologyByExample.RoyLattice.Upper
  D: TopologyByExample.FibrePatches.whole TopologyByExample.RoyLattice.Upper
witness_proofs:
  rich: 'TopologyByExample.FibrePatches.scheduled_rich TopologyByExample.RoyLattice.Upper'
  label-nonregular: 'TopologyByExample.FibrePatches.nonregular_of_nonsubmetrizable TopologyByExample.FibrePatches.upper_nonsubmetrizable'
  label-obstruction: 'TopologyByExample.FibrePatches.upper_nonsubmetrizable'
  large-sample: 'TopologyByExample.FibrePatches.whole_large TopologyByExample.RoyLattice.Upper'
  many-isolated: 'TopologyByExample.FibrePatches.whole_many TopologyByExample.RoyLattice.Upper'
example: 'the whole scheduled space with upper lattice labels'
example_name: 'the upper lattice patch space'
construction: base
lean:
  module: TopologyByExample.Spaces.FibrePatchResults
forms:
  subject: a nonseparable Cantor patch space with upper lattice labels
---
## Definition

Use [Roy's lattice without its lowest line](../roy-lattice-upper/index.md)
as the label space. This is a countable nontrivial
[connected space](../roy-lattice-upper/has-dispersion-point.md).
A continuous injection into a metric space is impossible since
distance from a fixed image point would give a nonconstant real
function with countable connected range. The label space is
second countable and hence [would be metrizable if regular](../../theorems/regular-t2-second-countable-implies-metrizable.md).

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

The carrier is [not submetrizable](../../families/labelled-cantor-patches/values/not-submetrizable.md).
Indeed, maps into second countable Tychonoff spaces
[collapse almost every full fibre](../../families/labelled-cantor-patches/results/collapse.md).
The carrier [fails countable paracompactness](../../families/labelled-cantor-patches/values/not-countably-paracompact.md).
