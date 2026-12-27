---
name: Ψ-space of all binary branches
family: psi-spaces
hypothesis: [full-tree]
order: 3
witness:
  I: '↥(Set.univ : Set TopologyByExample.PsiPartitions.Bits)'
  A: 'TopologyByExample.PsiPartitions.branches Set.univ'
witness_proofs:
  full-tree: 'rfl'
example: 'the family of all branches of the binary tree'
example_name: the Ψ-space of all binary branches
construction: base
lean:
  module: TopologyByExample.Spaces.PsiExamples
forms:
  subject: the Ψ-space of all binary branches
---
## Definition

Code finite binary strings by distinct natural numbers. For each
$x\in 2^{\mathbb N}$ take the set of codes of all its finite prefixes.
Use this entire branch family in the
[Ψ-space construction](../../families/psi-spaces/index.md).

## Description

The tips form a [closed discrete set of size $\mathfrak c$](../../families/psi-spaces/values/closed-discrete-continuum.md).
The space is [not countably paracompact](../../families/psi-spaces/values/not-countably-paracompact.md)
and [not pseudonormal](../../families/psi-spaces/values/not-pseudonormal.md).
The strings of zeros followed by a single one also rule out
[pseudocompactness](../../families/psi-spaces/values/not-pseudocompact-tree.md).
