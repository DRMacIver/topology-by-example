---
name: 'Separable Cantor patches with upper lattice labels'
family: labelled-cantor-patches
hypothesis: [rich, label-nonregular, label-obstruction, large-sample, sampled]
hypothesis_phrase: 'the patches are rich, the labels are neither regular nor submetrizable, and a countable sample has closure containing a discrete set of size $\mathfrak c$'
order: 5
witness:
  Y: TopologyByExample.RoyLattice.Upper
  D: TopologyByExample.FibrePatches.sampled TopologyByExample.RoyLattice.Upper
witness_proofs:
  rich: 'TopologyByExample.FibrePatches.scheduled_rich TopologyByExample.RoyLattice.Upper'
  label-nonregular: 'TopologyByExample.FibrePatches.nonregular_of_nonsubmetrizable TopologyByExample.FibrePatches.upper_nonsubmetrizable'
  label-obstruction: 'TopologyByExample.FibrePatches.upper_nonsubmetrizable'
  large-sample: 'TopologyByExample.FibrePatches.sampled_large TopologyByExample.RoyLattice.Upper'
  sampled: 'TopologyByExample.FibrePatches.sampled_sample TopologyByExample.RoyLattice.Upper'
example: 'the sample closure with upper lattice labels'
example_name: 'the upper lattice sample closure'
construction: base
lean:
  module: TopologyByExample.Spaces.FibrePatchResults
forms:
  subject: a separable Cantor patch space with upper lattice labels
---
## Definition

Use [Roy's lattice without its lowest line](../roy-lattice-upper/index.md)
as the label space. This is a countable nontrivial
[connected space](../roy-lattice-upper/has-dispersion-point.md).
A continuous injection into a metric space is impossible since
distance from a fixed image point would give a nonconstant real
function with countable connected range. The label space is
second countable and hence [would be metrizable if regular](../../theorems/regular-t2-second-countable-implies-metrizable.md).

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

The carrier is [not submetrizable](../../families/labelled-cantor-patches/values/not-submetrizable.md).
Indeed, maps into second countable Tychonoff spaces
[collapse almost every full fibre](../../families/labelled-cantor-patches/results/collapse.md).
The carrier [fails countable paracompactness](../../families/labelled-cantor-patches/values/not-countably-paracompact.md).
