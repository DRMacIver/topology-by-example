---
name: Ψ-space of the branches coded by scale graphs
family: psi-spaces
hypothesis: [scale-branches]
order: 2
witness:
  I: '↥TopologyByExample.PsiPartitions.Scale.exampleScale.graphs.codes'
  A: TopologyByExample.PsiPartitions.branches TopologyByExample.PsiPartitions.Scale.exampleScale.graphs.codes
witness_proofs:
  scale-branches: '⟨TopologyByExample.PsiPartitions.Scale.exampleScale, rfl⟩'
example: 'the branch family of the characteristic functions of a fixed bounding scale’s graphs'
example_name: the Ψ-space of branches coded by a bounding scale
construction: base
lean:
  module: TopologyByExample.Spaces.PsiExamples
forms:
  subject: a Ψ-space of the branches coded by scale graphs
---
## Definition

Start with the [graphs of a bounding scale](../psi-scale-graphs/index.md),
coded as subsets of $\mathbb N$. Take their characteristic functions
as a set $T$ of infinite binary strings. In the
[Ψ-space](../../families/psi-spaces/index.md) of their branches,
a tip has as trace the codes of the prefixes of a characteristic
function. For example, use the graphs of the
[recursively constructed scale](../../theorems/bounding-scales.md).

## Description

The graph codes form a [$\lambda$-set](../../families/psi-spaces/results/codes.md)
of [cardinality $\mathfrak b$](../../families/psi-spaces/results/scale-branches.md). Hence the space is
[pseudonormal](../../theorems/psi-branches-pseudonormal.md).
[Normality](../../theorems/psi-branches-normal.md) and
[countable paracompactness](../../theorems/psi-branches-delta.md)
have separate tests on $T$.
