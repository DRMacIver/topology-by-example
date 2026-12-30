---
name: Alexandroff duplicate of the continuum power of the figure-eight
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.DuplicateFigureEightPower.nonempty}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.DuplicateFigureEightPower.nontrivial}
lean:
  type: "TopologyByExample.AlexandroffDuplicate (ℝ → TopologyByExample.FigureEight)"
  module: TopologyByExample.Spaces.DuplicateFigureEightPower
forms:
  subject: the Alexandroff duplicate of the continuum power of the figure-eight
---
## Definition

Let $F$ be the [figure-eight](../figure-eight/index.md), two circles
joined at a single point. Give $Y=F^{\mathbb R}$ the product topology.
Take the [Alexandroff duplicate](../../operators/alexandroff-duplicate.md)
of $Y$ on the set $Y\times\{0,1\}$. Each outer point $(x,1)$ is
isolated. A neighbourhood base at the inner point $(x,0)$ consists of
$$
 (U\times\{0,1\})\setminus\{(x,1)\},
$$
where $U$ ranges over open neighbourhoods of $x$ in $Y$.

## Description

This [compact](compact.md) [Hausdorff](t2.md) space is
[normal](../../theorems/compact-t2-implies-normal.md).
Every nonempty $G_\delta$ contains an isolated point, making the
duplicate an [almost P-space](almost-p-space.md). The diagonal copy
of the figure-eight in the inner layer gives a
[nonabelian fundamental group](abelian-fundamental-group.md).
