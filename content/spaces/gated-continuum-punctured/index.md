---
name: Punctured gated continuum
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.GatedContinuumPunctured.Space
  module: TopologyByExample.Spaces.FrontierSpaces4
forms:
  subject: the punctured gated continuum
---
## Definition

Let $G$ be the [gated continuum](../gated-continuum/index.md), whose points carry a first coordinate in the block space $B = [0, 1]^{\mathbb{R}}$, and let $U_0 = \{p \in G : p_1 \ne 0\}$ be the complement of the zero-block slice. Since the projection $p \mapsto p_1$ is continuous and $B$ is Hausdorff, $\{0\}$ is closed in $B$, so $U_0$ is open in $G$. Equip $U_0$ with the subspace topology inherited from $G$.

## Description

This space is [Tychonoff](tychonoff-space.md), [separable](separable.md), and [locally connected](locally-connected.md), but does not have [countable extent](countable-extent.md) and has [no nontrivial convergent sequences](has-nontrivial-convergent-sequence.md).
