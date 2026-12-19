---
name: Plane with a cocountable point on one axis
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.CocountableAxis.Space
  module: TopologyByExample.Spaces.CocountableAxis
forms:
  subject: the plane with a cocountable point on one axis
---
## Definition

Adjoin a point $p$ to the Euclidean plane $P=\mathbb R^2$. A subset
of $X=P\cup\{p\}$ is open if its trace on $P$ is open in $P$ and,
whenever it contains $p$, it contains all but countably many points
of the horizontal axis. Equivalently, test openness on $P$ and on
the [real line with a cocountable point](../reals-cocountable-point/index.md)
mapped into $X$ by $x\mapsto(x,0)$ and $\infty\mapsto p$.

## Description

The space is [semiregular](semiregular.md),
[pseudoradial](pseudoradial.md) and
[hereditarily separable](hereditarily-separable.md). In particular it has
[countable tightness](../../theorems/hereditarily-separable-implies-countable-tightness.md)
and [countable spread](../../theorems/hereditarily-separable-implies-countable-spread.md).

It is [$k_2$-Hausdorff](k2-hausdorff.md) but
[fails to be weak Hausdorff](weak-hausdorff.md). Thus it cannot be
[compactly generated](../../theorems/k2-space-k2-hausdorff-implies-cgwh.md),
since that would make it [weak Hausdorff](../../theorems/cgwh-implies-weak-hausdorff.md).
