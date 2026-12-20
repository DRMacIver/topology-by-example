---
name: A marked line at the square of the compactified rationals
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.MarkedLineSquare.Space
  module: TopologyByExample.Spaces.MarkedLineSquare
forms:
  subject: the marked line at the square of the compactified rationals
---
## Definition

Let $Y$ be the [square](../opc-rationals-square/index.md) of the
one-point compactification of the rationals. Form $X$ from a real line
and a disjoint copy of $Y$. Use the same
[marking of the line](../marked-line/index.md), now with a sequence
$(b_i)_{i\in\mathbb N}$ listing all points of the countable space $Y$.

Thus a set is open when its traces on $\mathbb R$ and on $Y$ are open
and, whenever it contains $b_i$, it contains both $\pi(i,n)$ and
$-\pi(i,n)$ for all sufficiently large $n$. Here $\pi$ is the
[pairing function](../marked-line/index.md) and the bound may depend
on $i$. These tests are preserved by arbitrary unions and finite
intersections. The line is open and dense, and $Y$ is a closed copy
of the original square.

## Description

The space is [weak Hausdorff](weak-hausdorff.md), hence
[$k_2$-Hausdorff](../../theorems/weak-hausdorff-implies-k2-hausdorff.md)
with [unique sequential limits](../../theorems/k2-hausdorff-implies-unique-sequential-limits.md).
It has [$G_\delta$ points](gdelta-points.md) and
[closed retracts](closed-retracts.md), but
[not all compact sets are closed](kc-space.md).
