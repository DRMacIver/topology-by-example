---
name: 'Connected pseudocompact extension of the increasing-word tree'
family: circle-matrix-extensions
hypothesis: [three]
witness:
  X: 'TopologyByExample.Alpha.Tree.Point'
  h: 'TopologyByExample.Alpha.Tree.separation'
witness_proofs:
  three: '⟨TopologyByExample.Alpha.Tree.bisequential.ramsey, TopologyByExample.Alpha.Tree.negative⟩'
example: 'the extension of the tree of increasing words'
example_name: 'the connected extension of the increasing-word tree'
order: 2
construction: base
lean:
  module: TopologyByExample.Spaces.AlphaTwoTorusBranch
forms:
  subject: 'the connected extension of the increasing-word tree'
---
## Definition

Use the [tree of increasing words](../increasing-word-tree/index.md)
as $X$ in the [circle matrix extension](../../families/circle-matrix-extensions/index.md).
The tree is [bisequential](../../theorems/increasing-word-tree-bisequential.md),
so it has the [Ramsey property](../../theorems/bisequential-ramsey.md),
and it [fails $\alpha_2$](../increasing-word-tree/alpha-2.md).

## Description

The extension is
[connected](../../families/circle-matrix-extensions/values/connected.md)
and [pseudocompact](../../families/circle-matrix-extensions/values/pseudocompact.md).
It [has $\alpha_3$](../../families/circle-matrix-extensions/values/three-alpha-3.md)
and [fails $\alpha_2$](../../families/circle-matrix-extensions/values/three-alpha-2.md).
In fact the extension [is Ramsey](../../families/circle-matrix-extensions/results/ramsey.md).
All [compact subsets](../../families/circle-matrix-extensions/values/compact-sets-countable.md)
are countable.
