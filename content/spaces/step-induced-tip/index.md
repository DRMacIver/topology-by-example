---
name: The induced step function quotient with a cocountable point
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.StepTip.Space
  module: TopologyByExample.Spaces.StepTip
forms:
  subject: the induced step function quotient with a cocountable point
---
## Definition

Let $X$ be the [step function quotient](../step-induced-labels/index.md).
Adjoin a point $p$ to form $Y$. Keep the open subsets of $X$ open,
and take as the open neighbourhoods of $p$ the complements in $Y$
of countable closed subsets of $X$.

## Description

The space is [connected](connected.md), yet its two
[path components](aspherical.md) are $X$ and $\{p\}$.
It has [covering dimension at most one](dim-at-most-one.md) and is
[metacompact](metacompact.md). The original component still has
[torsion in its fundamental group](torsion-free-fundamental-group.md).
