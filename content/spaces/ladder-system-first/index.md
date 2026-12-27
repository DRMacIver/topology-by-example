---
name: Ladder systems on $\aleph_1$ nodes and tips with countable screens but no disjoint tails
family: ladder-systems
hypothesis: [aleph-one, unseparated, screened]
order: 2
witness:
  I: TopologyByExample.LadderSystems.FirstTips
  N: TopologyByExample.DowkerAlephTwo.Omega1 × Unit
  A: TopologyByExample.LadderSystems.firstLadders.system (fun _ ↦ ())
witness_proofs:
  aleph-one: TopologyByExample.LadderSystems.first_size_plain
  unseparated: TopologyByExample.LadderSystems.first_unseparated (fun _ ↦ ())
  screened: TopologyByExample.LadderSystems.first_screens (fun _ ↦ ())
example: 'ordinary ladders at every ordinal of countable cofinality below $\omega_1$'
example_name: the countable-limit ladder space
construction: base
lean:
  module: TopologyByExample.Spaces.LadderSystemExamples
forms:
  subject: a ladder system on $\aleph_1$ nodes and tips with countable screens but no disjoint tails
references:
  - source: fuchino-et-al-2010-reflection
    locator: 'Extended version, Proposition 6.3 and Claim 6.3.1, p. 27'
    note: 'The isolated successor nodes in the cited construction correspond to ordinary ordinal nodes by shifting each node up by one.'
---
## Definition

Take a [ladder system](../../families/ladder-systems/index.md)
with $\aleph_1$ tips and $\aleph_1$ nodes. Require that every
countable family of tips can be screened from the others, but
that no cutoff separates all the tips at once.

For example use every ordinal below $\omega_1$ as a node and
adjoin a tip for each ordinal $\alpha$ of countable cofinality.
Its ladder is a strictly increasing sequence converging to
$\alpha$ from below. These
[ordinary ordinal ladders](../../theorems/ladder-system-first-ordinals.md)
satisfy both conditions.

## Description

The spaces are [pseudonormal](../../families/ladder-systems/values/pseudonormal.md),
[locally compact](../../families/ladder-systems/values/locally-compact.md)
and [locally metrizable](../../families/ladder-systems/values/locally-metrizable.md).
They fail [meta-Lindelöfness](../../families/ladder-systems/values/not-meta-lindelof.md)
and [collectionwise Hausdorffness](../../families/ladder-systems/values/not-collectionwise-hausdorff.md).
