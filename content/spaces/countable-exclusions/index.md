---
name: Compatible labels with countable exclusions
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.ExclusionFamilies.Space .countable
  module: TopologyByExample.Spaces.ExclusionFamilies
forms:
  subject: the space of compatible labels with countable exclusions
---
## Definition

A label $(r,F)$ requires a real number $r$ and excludes the numbers
in a countable set $F\subseteq\mathbb R$ with $r\notin F$. A family
of labels is *compatible* if no required number is excluded by any
label in the family.

Take as points the nonempty finite compatible families. A set of
points is open if it is upward closed under inclusion. Thus the
least neighbourhood of $x$ is $\{y:x\subseteq y\}$. For a label $a$
write $U_a=\{x:a\in x\}$.

## Description

The space is [superconnected](superconnected.md) and
[compact-bounded](compact-bounded.md) with a
[point-finite base](point-finite-base.md). It fails
[star-Lindelöfness](star-lindelof.md). Restricting the exclusions
to [finite sets](../finite-exclusions/index.md) gives
[almost hereditary Lindelöfness](../finite-exclusions/almost-hereditarily-lindelof.md).
