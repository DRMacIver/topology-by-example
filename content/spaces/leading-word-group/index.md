---
name: 'Bisequential leading-index group failing $\alpha_2$'
family: leading-index-groups
construction: base
order: 1
hypothesis: [t1-labels, isolated, bisequential, not-two]
hypothesis_phrase: '$X$ is bisequential and $T_1$, fails $\alpha_2$ and has all points except $r$ isolated'
witness:
  X: TopologyByExample.Alpha.Tree.Point
  r: TopologyByExample.Alpha.LeadingTree.root
  e: TopologyByExample.Alpha.LeadingTree.code
witness_proofs:
  t1-labels: TopologyByExample.Alpha.Tree.separation.1
  isolated: TopologyByExample.Alpha.LeadingTree.isolated
  bisequential: TopologyByExample.Alpha.Tree.bisequential
  not-two: TopologyByExample.Alpha.Tree.negative
example: 'the free abelian group with leading indices labelled by nonempty increasing words'
example_name: 'the leading-index group on increasing words'
lean:
  module: TopologyByExample.Spaces.AlphaTwoLeadingTree
forms:
  subject: 'a bisequential leading-index group failing $\alpha_2$'
---
## Definition

Use the [leading-index construction](../../families/leading-index-groups/index.md)
with a bisequential $T_1$ space $X$ failing $\alpha_2$ and with
all points except $r$ isolated. For the example take the
[tree of increasing words](../increasing-word-tree/index.md) with
the empty word as root. This tree is
[bisequential](../../theorems/increasing-word-tree-bisequential.md)
and [fails $\alpha_2$](../increasing-word-tree/alpha-2.md).

## Description

These are countable regular Fréchet–Urysohn paratopological groups.
They [inherit bisequentiality](../../families/leading-index-groups/results/bisequential.md)
and hence have the [Ramsey property](../../theorems/bisequential-ramsey.md).
Every dense subset has
[$\alpha_3$](../../families/leading-index-groups/values/alpha-3.md)
and [fails $\alpha_2$](../../families/leading-index-groups/results/alpha.md).
In particular these groups cannot be first countable.
