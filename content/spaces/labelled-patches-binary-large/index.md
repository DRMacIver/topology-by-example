---
name: 'Nonseparable Cantor patches with binary labels'
family: labelled-cantor-patches
hypothesis: [rich, label-regular, label-submetrizable, large-sample, many-isolated]
hypothesis_phrase: 'the patches are rich, the labels are regular and submetrizable, and a carrier with $\mathfrak c$ isolated points contains a separable subspace with a discrete subset of size $\mathfrak c$'
order: 2
witness:
  Y: Bool
  D: TopologyByExample.FibrePatches.whole Bool
witness_proofs:
  rich: 'TopologyByExample.FibrePatches.scheduled_rich Bool'
  label-regular: 'inferInstance'
  label-submetrizable: 'inferInstance'
  large-sample: 'TopologyByExample.FibrePatches.whole_large Bool'
  many-isolated: 'TopologyByExample.FibrePatches.whole_many Bool'
example: 'the whole scheduled space with binary labels'
example_name: 'the binary patch space'
construction: base
lean:
  module: TopologyByExample.Spaces.FibrePatchResults
forms:
  subject: a nonseparable Cantor patch space with binary labels
---
## Definition

Use the discrete two-point space as the label space. Its discrete
metric makes it regular and metrizable.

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

Regularity of the labels gives
[ultranormality](../../families/labelled-cantor-patches/values/ultranormal.md) and
[countable paracompactness](../../families/labelled-cantor-patches/values/countably-paracompact.md).
The carrier has a
[separable metrizable compression](../../families/labelled-cantor-patches/values/separable-compression.md).
