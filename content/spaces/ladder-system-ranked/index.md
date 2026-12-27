---
name: Graded ladder systems on $\aleph_1$ nodes and tips with countable screens but no disjoint tails
family: ladder-systems
hypothesis: [aleph-one, unseparated, screened, graded]
order: 3
witness:
  I: TopologyByExample.LadderSystems.FirstTips
  N: TopologyByExample.DowkerAlephTwo.Omega1 × ℕ
  A: TopologyByExample.LadderSystems.firstLadders.system id
witness_proofs:
  aleph-one: TopologyByExample.LadderSystems.first_size_ranked
  unseparated: TopologyByExample.LadderSystems.first_unseparated id
  screened: TopologyByExample.LadderSystems.first_screens id
  graded: TopologyByExample.LadderSystems.firstLadders.graded
example: 'label the rungs of each countable-limit ladder on $\omega_1$ by their indices'
example_name: the ranked countable-limit ladder space
construction: base
lean:
  module: TopologyByExample.Spaces.LadderSystemExamples
forms:
  subject: a graded ladder system on $\aleph_1$ nodes and tips with countable screens but no disjoint tails
---
## Definition

Require a grading in addition to the
[countable screens and failure of disjoint tails](../ladder-system-first/index.md)
on $\aleph_1$ tips and $\aleph_1$ nodes.
For example replace the $n$th node $s_\alpha(n)$ of each ordinary
ordinal ladder by $(s_\alpha(n),n)$. The
[new label gives a grading](../../theorems/ladder-system-ordinals.md)
while [both separation conditions persist](../../theorems/ladder-system-first-ordinals.md).

## Description

These spaces are [pseudonormal](../../families/ladder-systems/values/pseudonormal.md)
[Moore spaces](../../families/ladder-systems/values/moore-space.md).
[Every subset is a $G_\delta$](../../families/ladder-systems/results/subsets.md),
but [no point-countable basis exists](../../families/ladder-systems/results/metric.md).
