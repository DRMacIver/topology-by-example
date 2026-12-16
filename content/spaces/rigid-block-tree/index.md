---
name: Rigid tree of hyperconnected blocks
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.BlockTrees.Tree TopologyByExample.BlockTrees.different
  module: TopologyByExample.Spaces.OrderAndOrdinal.Bundle11
forms:
  subject: the rigid tree of hyperconnected blocks
---
## Definition

Use the [tree of hyperconnected blocks](../../theorems/hyperconnected-block-tree.md)
on the free group $G$ with generators $a_n$ for $n\in\mathbb N$.
Choose a bijection $c:G\to\mathbb N$. The star at $g$ consists of $g$
and the vertices $ga_n$, with the topology of block $B_{c(g)}$
in the [two-limit construction](../few-maps-limits/index.md).
A set is open if its trace on each star is open.

## Description

This [countably infinite](countably-infinite.md)
[$T_1$ space](t1.md) is [rigid](rigid.md).
Every point is a [cut point](cut-point-space.md), and
[no injective sequence converges](has-nontrivial-convergent-sequence.md).
