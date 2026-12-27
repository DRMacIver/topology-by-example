---
name: Graded ladder systems on $\aleph_2$ nodes and tips with disjoint tails for small families but no global cutoff
family: ladder-systems
hypothesis: [aleph-two, unseparated, screened, graded, small-cuts]
requires: [square-omega-one]
order: 4
witness:
  I: TopologyByExample.LadderSystems.SecondTips required_pos_square_2d_omega_2d_one
  N: TopologyByExample.DowkerAlephTwo.Omega2 × ℕ
  A: (TopologyByExample.LadderSystems.secondLadders required_pos_square_2d_omega_2d_one).system id
witness_proofs:
  aleph-two: TopologyByExample.LadderSystems.second_size required_pos_square_2d_omega_2d_one
  unseparated: TopologyByExample.LadderSystems.second_unseparated required_pos_square_2d_omega_2d_one
  screened: TopologyByExample.LadderSystems.second_screens required_pos_square_2d_omega_2d_one
  graded: (TopologyByExample.LadderSystems.secondLadders required_pos_square_2d_omega_2d_one).graded
  small-cuts: TopologyByExample.LadderSystems.second_small required_pos_square_2d_omega_2d_one
example: 'ranked ladders on a stationary set of ordinals below $\omega_2$ with square terms of equal order type'
example_name: the ranked square ladder space
construction: base
lean:
  module: TopologyByExample.Spaces.LadderSystemExamples
forms:
  subject: a graded ladder system on $\aleph_2$ nodes and tips with disjoint tails for small families but no global cutoff
---
## Definition

Use a graded [ladder system](../../families/ladder-systems/index.md)
on $\aleph_2$ nodes and $\aleph_2$ tips. Require a screen for
every countable family of tips. Require that every family of at
most $\aleph_1$ ladders admits disjoint tails and that the entire
system does not.

For example take [ranked ordinal ladders](../../theorems/ladder-system-ordinals.md)
at the [stationary set of tips](../../theorems/ladder-system-square-set.md)
furnished by a [square sequence](../../axioms/square-omega-one.md)
on $\omega_2$. There are $\aleph_2$ tips since the stationary set
is unbounded.

## Description

In these [pseudonormal](../../families/ladder-systems/values/pseudonormal.md)
[Moore spaces](../../families/ladder-systems/values/moore-space.md)
every [subspace of size at most $\aleph_1$ is metrizable](../../families/ladder-systems/results/small-metric.md).
[Point-countable bases](../../theorems/ladder-system-reflection.md)
exist in all these small subspaces but not in the whole space.
