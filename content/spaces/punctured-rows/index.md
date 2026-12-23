---
name: Punctured rows
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.PuncturedRows.Space false
  module: TopologyByExample.Spaces.PuncturedRows
forms:
  subject: the punctured rows space
---
## Definition

Let $T$ be the [rigid tree layer](../rigid-tree-layer/index.md) and
$r$ its root. Take the disjoint sum $X=\mathbb N\times T$ of copies
of $T$, called rows. Mark $a_i=(i,r)$ in row $i$, write
$A=\{a_i:i\in\mathbb N\}$ and put $D=X\setminus A$.

Adjoin a point $p$. A set $U$ is open if $U\cap X$ is open in $X$
and $p\in U$ implies $D\subseteq U$. These conditions are preserved
by arbitrary unions and finite intersections. The rows are open and
$C=\{p\}\cup D$ is the least open neighbourhood of $p$.

## Description

Every neighbourhood of $p$ is dense and removing $p$ leaves a totally
disconnected space, so $p$ is a [dispersion point](has-dispersion-point.md).
There are [compact neighbourhoods](weakly-locally-compact.md) at all
points, although the [marks form an infinite closed discrete set](compact.md).
Allowing finite deletions from $D$ gives the
[cofinite variant](../cofinite-punctured-rows/index.md).
