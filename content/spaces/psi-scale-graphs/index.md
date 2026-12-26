---
name: Ψ-space of the graphs of a bounding scale
family: psi-spaces
hypothesis: [scale-graphs]
order: 1
witness:
  I: TopologyByExample.CardinalCharacteristics.BoundingIndex
  A: TopologyByExample.PsiPartitions.Scale.exampleScale.graphs
witness_proofs:
  scale-graphs: '⟨TopologyByExample.PsiPartitions.Scale.exampleScale, rfl⟩'
example: 'the graph family of a scale obtained by successively dominating earlier functions'
example_name: the Ψ-space of a bounding scale
construction: base
lean:
  module: TopologyByExample.Spaces.PsiExamples
forms:
  subject: a Ψ-space of the graphs of a bounding scale
---
## Definition

Choose a [$\mathfrak b$-scale](../../theorems/bounding-scales.md)
$(f_\alpha)_{\alpha<\mathfrak b}$. Take the
[Ψ-space](../../families/psi-spaces/index.md) on the graphs
$$
A_\alpha=\{(n,f_\alpha(n)):n\in\mathbb N\},
$$
coding $\mathbb N^2$ by $\mathbb N$. These graphs are almost disjoint
since the functions are strictly ordered at all sufficiently large
arguments for each pair. For example, use the scale obtained by
successively dominating earlier functions and the corresponding
terms of a fixed unbounded family.

## Description

The space is [pseudonormal](../../families/psi-spaces/results/scale-graphs.md)
and has [cardinality $\mathfrak b$](../../families/psi-spaces/results/cardinality.md).
It [fails pseudocompactness](../../families/psi-spaces/values/not-pseudocompact.md).
When $\mathfrak b=\mathfrak d$ this gives a
[pseudonormal Ψ-space of size $\mathfrak d$](../../theorems/psi-dominating-number.md).
In the [Cohen model over the continuum hypothesis](../../theorems/psi-consistency-cases.md)
no pseudonormal Ψ-like space has cardinality $\mathfrak d$.
