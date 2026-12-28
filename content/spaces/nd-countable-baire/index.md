---
name: 'Baire space with countable nowhere dense deletions'
family: nowhere-dense-deletions
hypothesis: [countable-bound, polish, uncountable, crowded, cdh, group, bihomogeneous, totally-separated, zero-dimensional, nowhere-locally-compact, noncompact]
order: 4
witness:
  X: 'ℕ → ℕ'
  κ: 'Cardinal.aleph0'
witness_proofs:
  group: 'TopologyByExample.PolishSpaces.baireSpace_admitsTopologicalGroupStructure'
  countable-bound: 'rfl'
  cdh: 'TopologyByExample.PolishSpaces.baireSpace_countableDenseHomogeneous'
  bihomogeneous: 'TopologyByExample.ThinDeletion.baire_bihomogeneous'
  uncountable: 'TopologyByExample.ThinDeletion.baire_large'
  crowded: 'TopologyByExample.ThinDeletion.baire_perfect'
  nowhere-locally-compact: 'TopologyByExample.CountableDeletion.baire_nowhere'
  noncompact: 'TopologyByExample.CountableDeletion.baire_noncompact'
example: '$(\mathbb N^{\mathbb N})_{\aleph_0}$'
construction: base
lean:
  module: TopologyByExample.Spaces.ThinDeletionStudy
forms:
  subject: 'Baire space with countable nowhere dense deletions'
---
## Definition

Take [Baire space](../baire-space/index.md) with the
[bounded nowhere dense deletion topology](../../families/nowhere-dense-deletions/index.md)
for $\kappa=\aleph_0$.

## Description

The space is [hereditarily Lindelöf](../../families/nowhere-dense-deletions/values/hereditarily-lindelof.md)
but [fails Menger selection](../../families/nowhere-dense-deletions/values/not-menger.md). It retains the
[Baire property](../../families/nowhere-dense-deletions/values/baire.md) and
[countable dense homogeneity](../../families/nowhere-dense-deletions/values/countable-dense-homogeneous.md)
while [tightness becomes uncountable](../../families/nowhere-dense-deletions/values/not-countable-tightness.md).
