---
name: One-point compactification of the Σ-product of continuum many real lines
construction:
  operator: one-point-compactification
  args: [sigma-product-real-lines]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: 'OnePoint ↥(TopologyByExample.PointGames.sigmaGroup ℝ)'
  module: TopologyByExample.Spaces.OpcSigmaProductRealLines
forms:
  subject: the one-point compactification of the Σ-product of continuum many real lines
---
## Definition

Let $G$ be the [Σ-product of continuum many real lines](../sigma-product-real-lines/index.md),
the subspace of $\mathbb R^{\mathbb R}$ consisting of functions with
countable support. Form its [one-point compactification](../../operators/one-point-compactification.md)
$X=G\cup\{\infty\}$. The subspace $G$ is open in $X$, and the open
neighbourhoods of $\infty$ are the complements in $X$ of compact
subsets of $G$.

## Description

The space is [compact](compact.md) and [KC](kc-space.md). Yet any
countable collection of neighbourhoods of zero and neighbourhoods
of infinity has a common point. This prevents
[subparacompactness](subparacompact.md).
