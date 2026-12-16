---
name: Σ-product of continuum many real lines
aliases: ['Countable-support subspace of $\mathbb R^{\mathbb R}$']
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: '↥(TopologyByExample.PointGames.sigmaGroup ℝ)'
  module: TopologyByExample.Theorems.Compactness.Bundle07
forms:
  subject: the Σ-product of continuum many real lines
---
## Definition

The **$\Sigma$-product of continuum many real lines** is the subspace
$$
G=\{x\in\mathbb R^{\mathbb R}:\{i\in\mathbb R:x(i)\ne0\}
      \text{ is countable}\}
$$
of the product of copies of the usual real line indexed by $\mathbb R$.

## Description

Under pointwise addition and scalar multiplication this is a
[real topological vector space](real-tvs-topology.md).
Countable supports give a winning strategy in the [proximal game](proximal.md).
Yet a countable family of nonempty open sets can never serve as a
[local $\pi$-base at zero](countable-pi-character.md).
