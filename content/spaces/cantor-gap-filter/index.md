---
name: A Menger filter in Cantor space
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.GapFilter.CantorExample.nonempty}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.GapFilter.CantorExample.nontrivial}
lean:
  type: TopologyByExample.GapFilter.CantorExample.Space
  module: TopologyByExample.Spaces.CantorGapFilter
forms:
  subject: the Menger filter in Cantor space
---
## Definition

Fix a [filter $\mathcal F$ on $\mathbb N$ with prescribed gaps and finite selections](../../theorems/gap-filter-finite-selections.md).
Identify each $A\in\mathcal F$ with its characteristic function in
the [Cantor set](../cantor-set/index.md) $2^{\mathbb N}$ and give
$\mathcal F$ the subspace topology. A basic neighbourhood prescribes
the answers to finitely many questions of the form $i\in A$.

## Description

The filter has [Menger finite powers](omega-menger.md). Its prescribed
gaps nevertheless give a sequence of clopen covers witnessing the
[failure of the Hurewicz property](hurewicz.md). In particular it
fails to be [projectively Hurewicz](../../properties/projectively-hurewicz.md),
as the identity map onto this [second-countable](second-countable.md)
[metrizable](metrizable.md) space shows.

The same filter is used in two extensions, one [with isolated points](../menger-filter-set-with-isolated-points/index.md)
and one [with a dense countable set](../menger-filter-set-with-dense-countable-set/index.md).
It is closed in both.
