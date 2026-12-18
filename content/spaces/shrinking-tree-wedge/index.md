---
name: Shrinking wedge of trees of ultrafilter blocks
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.ShrinkingTreeWedge.Space
  module: TopologyByExample.Spaces.ShrinkingTreeWedge
forms:
  subject: the shrinking wedge of trees of ultrafilter blocks
---
## Definition

Take copies $D_i$, $i\in\mathbb N$, of the
[tree of ultrafilter blocks](../ultrafilter-block-tree/index.md)
and identify their roots to a single point $p$. Call the copies the
*arms* of the wedge.

A set $U$ is open if its trace on each arm is open and, whenever
$p\in U$, it contains every arm with at most finitely many exceptions.
These conditions are preserved by arbitrary unions and finite
intersections. Each arm has its original topology. An open subset of
an arm missing the root is already open in the wedge, and one containing
the root extends to an open set by adjoining all other arms.

## Description

The wedge is [locally connected](locally-connected.md) and
[semiregular](semiregular.md). It is [KC](kc-space.md), has
[unique sequential limits](unique-sequential-limits.md) and admits a
[sequence of distinct points converging to the root](sequentially-discrete.md),
although it [fails Hausdorff separation](t2.md).
