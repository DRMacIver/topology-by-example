---
name: 'Cantor space with countable nowhere dense deletions'
family: nowhere-dense-deletions
hypothesis: [countable-bound, polish, uncountable, crowded, cdh, group, bihomogeneous, totally-separated, zero-dimensional, compact]
order: 2
witness:
  X: 'ℕ → Bool'
  κ: 'Cardinal.aleph0'
witness_proofs:
  group: 'TopologyByExample.PolishSpaces.cantorSet_admitsTopologicalGroupStructure'
  countable-bound: 'rfl'
  cdh: 'TopologyByExample.PolishSpaces.cantorSet_countableDenseHomogeneous'
  bihomogeneous: 'TopologyByExample.ThinDeletion.cantor_bihomogeneous'
  polish: 'TopologyByExample.ThinDeletion.cantor_polish'
  uncountable: 'TopologyByExample.ThinDeletion.cantor_large'
example: '$(2^{\mathbb N})_{\aleph_0}$'
construction: base
lean:
  module: TopologyByExample.Spaces.ThinDeletionStudy
forms:
  subject: 'Cantor space with countable nowhere dense deletions'
---
## Definition

Take [Cantor space](../cantor-set/index.md) with the
[bounded nowhere dense deletion topology](../../families/nowhere-dense-deletions/index.md)
for $\kappa=\aleph_0$.

## Description

The refinement remains [totally separated](../../families/nowhere-dense-deletions/values/totally-separated.md)
and [pseudocompact](../../families/nowhere-dense-deletions/values/pseudocompact.md), yet all its
[compact subspaces are finite](../../families/nowhere-dense-deletions/values/anticompact.md).
It has [uncountable tightness](../../families/nowhere-dense-deletions/values/not-countable-tightness.md)
and [countable $\pi$-weight](../../families/nowhere-dense-deletions/values/countable-pi-weight.md).
