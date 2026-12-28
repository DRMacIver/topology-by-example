---
name: Compatible labels with finite exclusions
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.ExclusionFamilies.Space .finite
  module: TopologyByExample.Spaces.ExclusionFamilies
forms:
  subject: the space of compatible labels with finite exclusions
---
## Definition

A label $(r,F)$ specifies a real number $r$ and a finite set
$F\subseteq\mathbb R$ with $r\notin F$. It requires $r$ and excludes
the numbers in $F$. A family of labels is *compatible* if no required
number is excluded by any label in the family.

Take as points the nonempty finite compatible families of labels.
A set of points is open if it is upward closed under inclusion. Thus
the least neighbourhood of $x$ is $\{y:x\subseteq y\}$. For a label
$a$ write $U_a=\{x:a\in x\}$.

## Description

The space has a [point-finite base](point-finite-base.md) and is
[compact-bounded](compact-bounded.md). It is
[almost hereditarily Lindelöf](almost-hereditarily-lindelof.md),
yet fails both [star-compactness](star-compact.md) and
[strong star-Lindelöfness](strongly-star-lindelof.md).
Allowing [countable exclusions](../countable-exclusions/index.md)
also prevents [star-Lindelöfness](../countable-exclusions/star-lindelof.md).
