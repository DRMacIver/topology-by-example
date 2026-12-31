---
name: Ψ-space of one label of a maximal almost disjoint family
family: psi-spaces
hypothesis: [uncountable]
order: 5
witness:
  I: '↥(TopologyByExample.Alpha.Slice.part 0)'
  A: 'TopologyByExample.Alpha.Slice.family'
witness_proofs:
  uncountable: TopologyByExample.Alpha.Slice.uncountable
example: the members with label zero in a labelled maximal almost disjoint family
example_name: the Ψ-space of the zero-labelled family
construction: base
lean:
  module: TopologyByExample.Spaces.CompactPsiSliceFacts
forms:
  subject: the Ψ-space of the zero-labelled family
---
## Definition

Take the [labelled maximal almost disjoint family](../../theorems/countable-slicing-of-mad-family.md)
$\mathcal M$ used for the [countable labelled space](../labelled-almost-disjoint-space/index.md).
Write $\mathcal A$ and $\mathcal B$ for its subfamilies with labels
$0$ and $1$. Form the [Ψ-space](../../families/psi-spaces/index.md)
of $\mathcal A$. Its tips are indexed by the members of $\mathcal A$,
of which there are [uncountably many](../../theorems/labelled-family-uncountable-traces.md).

## Description

Neither [pseudonormality](pseudonormal.md) nor
[pseudocompactness](pseudocompact.md) holds here. The other label
gives a family of sequences escaping every compact set. No infinite
subfamily can have infinite intersections with a single set that
also escapes every compact set.
