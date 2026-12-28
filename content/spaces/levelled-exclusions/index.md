---
name: Compatible labels at distinct levels
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.LevelledExclusions.Space
  module: TopologyByExample.Spaces.LevelledExclusions
forms:
  subject: the space of compatible labels at distinct levels
---
## Definition

A label $(r,F)$ requires a real number $r$ and excludes a countable
set $F\subseteq\mathbb R$ with $r\notin F$. Its level is
$\max(0,\lfloor r\rfloor)$. A family is *compatible* if no required
number is excluded by any of its labels.

Take as points the nonempty finite compatible families with at most
one label at each level. A set is open if it is upward closed under
inclusion. Equivalently, take the subspace of
[compatible labels with countable exclusions](../countable-exclusions/index.md)
defined by the restriction on levels. Write $U_a=\{x:a\in x\}$ for
the open set requiring a given label $a$.

## Description

The space is [superconnected](superconnected.md) and admits a
[$\sigma$-disjoint base](sigma-disjoint-base.md) but fails
[star-Lindelöfness](star-lindelof.md).
