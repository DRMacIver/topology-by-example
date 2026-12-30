---
name: Marked sum of Cantor sets
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.SectionSum.CantorRows.X
  module: TopologyByExample.Spaces.SectionSumCompletion
forms:
  subject: the marked sum of Cantor sets
---
## Definition

Take countably many copies of [Cantor space](../cantor-set/index.md)
$C=\{0,1\}^{\mathbb N}$. In the $n$th row mark the all-zero sequence,
giving a point $m_n$. Fix a
[free ultrafilter](../../glossary/filter-and-ultrafilter.md) $p$ on $\mathbb N$.

This is the [marked sum](../../theorems/section-sum-density.md)
on $\mathbb N\times C$. A nonempty set $U$ is open when it is open
in the ordinary sum and $\{n:m_n\in U\}\in p$.

## Description

The marks form a [countable dense retract](closed-retracts.md).
The space is [hyperconnected](hyperconnected.md), yet all its countably
compact subsets are [closed](strongly-kc.md) and lie in
[finitely many rows](../../theorems/section-sum-compact.md).

Homeomorphisms can match [any two finite tuples](strongly-2-homogeneous.md)
of distinct points, but [some countable dense sets](countable-dense-homogeneous.md)
cannot be matched. The difference appears in the
[description of self-maps](results/self-maps.md).
Every nonconstant continuous self-map fixes infinitely many marks.
