---
name: One-point compactification of Arens space
construction:
  operator: one-point-compactification
  args: [arens-space]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: OnePoint TopologyByExample.ArensSpace
  module: TopologyByExample.Spaces.OpcArensSpace
forms:
  subject: the one-point compactification of Arens space
---
## Definition

The [one-point compactification](../../operators/one-point-compactification.md) $X^*=X\cup\{\infty\}$ of
[Arens space](../arens-space/index.md) $X$. Its points are the isolated points $x_{m,n}$, the column limits
$y_m=\lim_n x_{m,n}$, the limit $z=\lim_m y_m$ and $\infty$.

## Description

A compact subset of $X$ contains points $x_{m,n}$ for only finitely many $m$. So every neighbourhood of $\infty$
contains all the points $x_{m,n}$ with $m$ large, and $z$ lies in the interior of its closure. This makes the
space [not semiregular](semiregular.md), although Arens space itself is [zero-dimensional](../arens-space/zero-dimensional.md).
