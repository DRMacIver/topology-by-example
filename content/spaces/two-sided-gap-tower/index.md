---
name: Two-sided gap space partitioning the positive shifted tower complements
aliases: [two-sided tower partition space]
family: two-sided-gaps
hypothesis: [partitions]
order: 2
witness: {G: TopologyByExample.TwoSidedGap.towerPartition.cleared}
witness_proofs: {partitions: TopologyByExample.TwoSidedGap.partitions_cleared}
example: 'the tower partition with its two initial layers replaced by empty sets'
example_name: the two-sided gap space from the partition with empty initial layers
construction: base
lean:
  module: TopologyByExample.Spaces.TwoSidedGapExamples
forms:
  subject: a two-sided gap space partitioning the positive shifted tower complements
---
## Definition

Take a [two-sided gap space](../../families/two-sided-gaps/index.md)
with $A_0=B_0=\varnothing$ and
$A_\alpha\cup B_\alpha=\mathbb N\setminus T_{\alpha+1}$ for all
$0<\alpha<\omega_1$, where $(T_\xi)_{\xi<\tau}$ is the fixed tower of
least length. For example,
[empty the initial layers](../../families/two-sided-gaps/results/cleared.md)
of the [full partition](../../families/two-sided-gaps/results/partition.md).

## Description

The space is [not normal](../../families/two-sided-gaps/values/not-normal.md).
It is [countably compact](../../families/two-sided-gaps/results/tower-number.md)
exactly when [the tower number is $\aleph_1$](../../axioms/tower-number-aleph-one.md).
By the [capture criterion](../../families/two-sided-gaps/results/capture.md),
the same condition decides whether its
[Stone–Čech remainder](../../families/two-sided-gaps/results/stone-cech.md)
is a singleton.
