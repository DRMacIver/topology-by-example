---
name: One-point compactification of the discrete natural numbers
aliases: [convergent sequence with its limit, '$\mathbb{N}^*$']
construction:
  operator: one-point-compactification
  args: [discrete-naturals]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: OnePoint ℕ
  module: TopologyByExample.Theorems.OpenProblemSpaceProperties
forms:
  subject: the one-point compactification of the discrete natural numbers
---
## Definition

The [one-point compactification](../../operators/one-point-compactification.md) of the [countably infinite discrete space](../discrete-naturals/index.md) $\mathbb{N}$: the set $\mathbb{N} \cup \{\infty\}$ in which each $n \in \mathbb{N}$ is isolated and the open neighbourhoods of $\infty$ are the cofinite subsets containing $\infty$.

## Description

This space is homeomorphic to the [countable successor ordinal](../countable-successor-ordinal/index.md) $\omega + 1$, a convergent sequence together with its limit point.
