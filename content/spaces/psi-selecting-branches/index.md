---
name: Ψ-space of a family of branches with eventual selection
family: psi-spaces
hypothesis: [uncountable]
order: 4
witness:
  I: '↥TopologyByExample.PsiPartitions.selectingSet'
  A: 'TopologyByExample.PsiPartitions.branches TopologyByExample.PsiPartitions.selectingSet'
witness_proofs:
  uncountable: TopologyByExample.PsiPartitions.selectingSet_uncountable
example: 'the branches in a family of size $\mathfrak t$ with eventual selection'
example_name: the Ψ-space of branches with eventual selection
construction: base
lean:
  module: TopologyByExample.Spaces.PsiSelectingFacts
forms:
  subject: the Ψ-space of branches with eventual selection
---
## Definition

Choose a [family of branches](../../theorems/psi-branch-selecting-family.md)
$T\subseteq 2^{\mathbb N}$ of size $\mathfrak t$ with eventual selection
for open arrays. Form the [Ψ-space](../../families/psi-spaces/index.md)
whose traces are the sets of finite prefixes of these branches, coded
by natural numbers.

## Description

The tips form an
[uncountable closed discrete set](../../families/psi-spaces/values/not-countable-extent.md).
Nevertheless the [one-point compactification](../compact-psi-selecting-branches/index.md)
is [strictly Fréchet–Urysohn](../compact-psi-selecting-branches/strictly-frechet-urysohn.md).
