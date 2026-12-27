---
name: The uniform box power with binary branch tests
family: branch-box-powers
hypothesis: [nonempty, infinite, closed, uncountable, cantor, binary]
hypothesis_phrase: '$A$ consists of all binary branches'
witness:
  A: 'TopologyByExample.BranchBox.binary'
witness_proofs:
  nonempty: 'TopologyByExample.BranchBox.binary_rich.nonempty'
  infinite: 'TopologyByExample.BranchBox.binary_rich.infinite'
  closed: 'TopologyByExample.BranchBox.binary_compact.isClosed'
  uncountable: 'TopologyByExample.BranchBox.binary_rich.uncountable'
  cantor: 'TopologyByExample.BranchBox.binary_rich'
  binary: 'rfl'
example: 'the uniform box power with binary branch tests'
example_name: 'The uniform box power with binary branch tests'
order: 2
construction: base
lean:
  module: TopologyByExample.Spaces.BranchBoxProfiles
forms:
  subject: 'the uniform box power with binary branch tests'
---
## Definition

Use the [uniform power with branch tests](../../families/branch-box-powers/index.md)
with $A=\{0,1\}^{\mathbb N}$. The letters may still contain
arbitrary finite words.

## Description

The compact family of tests already gives a
[nonnormal](../../families/branch-box-powers/values/normal.md)
power of a [proximal uniform space](../../families/branch-box-powers/results/proximal.md).
Its [tightness and character](../../families/branch-box-powers/results/characters.md)
are both the continuum since the tests are indexed by binary
sequences.
