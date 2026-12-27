---
name: Full binary transversal fans
family: transversal-fans
hypothesis: [binary, full, finite-rows, short]
order: 1
witness:
  K: Bool
  M: TopologyByExample.TransversalFans.Data.finiteFan Bool
witness_proofs:
  binary: 'Cardinal.mk_bool'
  full: '⟨inferInstance, TopologyByExample.TransversalFans.Data.finiteFan_full Bool⟩'
  finite-rows: 'TopologyByExample.TransversalFans.Data.finiteRows_of_finite _'
  short: 'TopologyByExample.TransversalFans.Data.boolean_short'
example: 'the fan of all partial transversals of the binary tree'
example_name: 'the binary transversal fan'
construction: base
lean:
  module: TopologyByExample.Spaces.TransversalFanExamples
forms:
  subject: a full binary transversal fan
---
## Definition

Use a [full transversal fan](../../families/transversal-fans/index.md)
with a two-symbol alphabet. Every partial transversal has at most
two branches, since the splitting coordinate distinguishes its
members. For example, the
[maximal family](../../theorems/transversal-fan-maximal.md)
for finite intersections at each level consists of all partial
transversals at that level.

## Description

The fan is
[metacompact](../../families/transversal-fans/values/metacompact.md)
and its [standard basis is weakly uniform](../../families/transversal-fans/results/uniform.md).
Yet [some countable set of tips cannot be separated from the remaining tips](../../families/transversal-fans/results/binary.md),
so this [Moore space](../../families/transversal-fans/values/moore-space.md)
is [not pseudonormal](../../families/transversal-fans/values/not-pseudonormal.md).
