---
name: 'Normal successors without complete normality in a nonhitting $\gamma\mathbb N$-space'
family: gamma-towers
hypothesis: [missing, normal-successors, unseparated]
requires: [uncountable-q-set]
hypothesis_phrase: 'the chain misses an infinite set and the successor subspace is normal, but some disjoint unions of intervals have no separator'
order: 2
witness:
  C: 'TopologyByExample.GammaTowers.splitExample required_pos_uncountable_2d_q_2d_set'
witness_proofs:
  missing: 'TopologyByExample.GammaTowers.split_missing required_pos_uncountable_2d_q_2d_set'
  normal-successors: 'TopologyByExample.GammaTowers.split_successors required_pos_uncountable_2d_q_2d_set'
  unseparated: 'TopologyByExample.GammaTowers.split_unseparated required_pos_uncountable_2d_q_2d_set'
example: 'the sparse coloured chain stretched along branches from a $Q$-set'
construction: base
lean:
  module: TopologyByExample.Spaces.GammaTowerWitnesses
forms:
  subject: 'a nonhitting $\gamma\mathbb N$-space with normal successors and no complete normality'
---
## Definition

Use a [$\gamma\mathbb N$-space](../../families/gamma-towers/index.md) whose chain
is not hitting. Require a normal successor subspace and a
pair of families of intervals with disjoint unions and no separator.
Given [an uncountable $Q$-set](../../axioms/uncountable-q-set.md),
[stretching the sparse coloured chain](../../theorems/gamma-tower-successor-gap.md)
does this, since [failure of hitting is preserved](../../families/gamma-towers/results/stretch-hitting.md).

## Description

The space [is not completely normal](../../families/gamma-towers/results/separation.md).
Even so, [every subspace is pseudonormal](../../families/gamma-towers/results/pseudonormality.md).
Existence of the uncountable $Q$-set
[is necessary](../../families/gamma-towers/results/successor-q.md).
