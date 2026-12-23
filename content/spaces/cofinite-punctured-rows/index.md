---
name: Punctured rows with finite deletions
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.PuncturedRows.Space true
  module: TopologyByExample.Spaces.PuncturedRows
forms:
  subject: the punctured rows space with finite deletions
---
## Definition

As in the [punctured rows space](../punctured-rows/index.md), let
$X=\mathbb N\times T$ be a disjoint sum of copies of the
[rigid tree layer](../rigid-tree-layer/index.md), with the root $a_i$
marked in each row $i$. Put $A=\{a_i:i\in\mathbb N\}$ and
$D=X\setminus A$.

Adjoin a point $p$. A set $U$ is open if $U\cap X$ is open in $X$
and $D\setminus U$ is finite whenever $p\in U$. Arbitrary unions
and finite intersections preserve these conditions. The rows are
open and $C=\{p\}\cup D$ is an open neighbourhood of $p$.

## Description

The finite deletions make the space [$T_1$](t1.md).
Every neighbourhood of $p$ is still dense, and $p$ is a
[dispersion point](has-dispersion-point.md). Every point has a
[compact neighbourhood](weakly-locally-compact.md).
