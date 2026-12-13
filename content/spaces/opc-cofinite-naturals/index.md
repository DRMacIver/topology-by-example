---
name: One-point compactification of the cofinite topology on $\mathbb{N}$
construction:
  operator: one-point-compactification
  args: [cofinite-naturals]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: OnePoint (CofiniteTopology ℕ)
  module: TopologyByExample.Operators.CoreOnePointTransfers
forms:
  subject: 'the one-point compactification of the cofinite topology on $\mathbb{N}$'
---
## Definition

The [one-point compactification](../../operators/one-point-compactification.md) of the
[cofinite topology on a countably infinite set](../cofinite-naturals/index.md).

## Description

Because the cofinite topology on $\mathbb{N}$ is compact, the adjoined point $\infty$ is isolated,
so this space is of [second category](second-category.md), even though the cofinite topology on
$\mathbb{N}$ is meagre in itself.
