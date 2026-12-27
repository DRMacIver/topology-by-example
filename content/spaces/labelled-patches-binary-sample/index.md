---
name: 'Separable Cantor patches with binary labels'
family: labelled-cantor-patches
hypothesis: [rich, label-regular, label-submetrizable, large-sample, sampled]
hypothesis_phrase: 'the patches are rich, the labels are regular and submetrizable, and a countable sample has closure containing a discrete set of size $\mathfrak c$'
order: 1
witness:
  Y: Bool
  D: TopologyByExample.FibrePatches.sampled Bool
witness_proofs:
  rich: 'TopologyByExample.FibrePatches.scheduled_rich Bool'
  label-regular: 'inferInstance'
  label-submetrizable: 'inferInstance'
  large-sample: 'TopologyByExample.FibrePatches.sampled_large Bool'
  sampled: 'TopologyByExample.FibrePatches.sampled_sample Bool'
example: 'the sample closure with binary labels'
example_name: 'the binary sample closure'
construction: base
lean:
  module: TopologyByExample.Spaces.FibrePatchResults
forms:
  subject: a separable Cantor patch space with binary labels
---
## Definition

Use the discrete two-point space as the label space. Its discrete
metric makes it regular and metrizable.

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

Regularity of the labels gives
[ultranormality](../../families/labelled-cantor-patches/values/ultranormal.md) and
[countable paracompactness](../../families/labelled-cantor-patches/values/countably-paracompact.md).
The carrier has a
[separable metrizable compression](../../families/labelled-cantor-patches/values/separable-compression.md).
