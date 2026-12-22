---
name: One-point compactification of the punctured open interval
construction:
  operator: one-point-compactification
  args: [punctured-open-interval]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: OnePoint (ℝ ⊕ ℝ)
  module: TopologyByExample.Operators.CoreOnePointTransfers
forms:
  subject: the one-point compactification of the punctured open interval
---
## Definition

The [one-point compactification](../../operators/one-point-compactification.md) of the
[punctured open interval](../punctured-open-interval/index.md) $\mathbb{R} \sqcup \mathbb{R}$.

## Description

Adjoining the point at infinity glues the two copies of $\mathbb{R}$ into a wedge of two circles
at $\infty$, which is [injectively path connected](injectively-path-connected.md) and hence path connected, even though the
punctured open interval is disconnected.
