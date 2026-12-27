---
name: 'Nonhitting $\gamma\mathbb N$-spaces with nonnormal successors'
family: gamma-towers
hypothesis: [missing, bad-successors]
hypothesis_phrase: 'the chain misses an infinite set and the successor subspace fails normality'
order: 1
witness:
  C: 'TopologyByExample.GammaTowers.sparse'
witness_proofs:
  missing: 'TopologyByExample.GammaTowers.sparse_missing'
  bad-successors: 'TopologyByExample.GammaTowers.sparse_nonnormal'
example: 'the sparse coloured chain on the binary tree'
construction: base
lean:
  module: TopologyByExample.Spaces.GammaTowerWitnesses
forms:
  subject: 'a nonhitting $\gamma\mathbb N$-space with nonnormal successors'
---
## Definition

Use a [$\gamma\mathbb N$-space](../../families/gamma-towers/index.md) whose chain misses
some infinite set, meeting it in a finite set at every stage.
Require the successor subspace to be nonnormal.
The [sparse coloured chain](../../theorems/gamma-tower-sparse-construction.md)
has this property and misses the odd integers.

## Description

The space is [ultranormal](../../families/gamma-towers/values/ultranormal.md) and
[hereditarily pseudonormal](../../families/gamma-towers/results/pseudonormality.md).
It fails [complete normality](../../families/gamma-towers/results/separation.md) by
the [successor test](../../families/gamma-towers/results/successor-test.md), and
[is not pseudocompact](../../families/gamma-towers/results/pseudocompactness.md).
[Realisability](../../families/gamma-towers/results/realisable.md) is equivalent to
[$\mathfrak t>\aleph_1$](../../axioms/tower-number-aleph-one.md).
