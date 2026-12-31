---
name: Two-branch line
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.TwoBranchLine
  module: TopologyByExample.Spaces.FrontierSpaces3
forms:
  subject: the two-branch line
---
## Definition

Take two copies of $\mathbb{R}$ indexed by $b \in \{0, 1\}$, and identify the points with the same negative coordinate $t < 0$ across the two copies. Write $s_b : \mathbb{R} \to X$ for the inclusion of the $b$-th copy and $c : X \to \mathbb{R}$ for the projection to the real coordinate. Equip $X$ with the final topology induced by $s_0$ and $s_1$: a set $U \subseteq X$ is open if and only if both $s_0^{-1}(U)$ and $s_1^{-1}(U)$ are open in $\mathbb{R}$.

The projection $c$ is continuous because $s_b^{-1}(c^{-1}(V)) = V$ for every open $V \subseteq \mathbb{R}$. Each inclusion $s_b$ is continuous by definition, injective since $c \circ s_b = \operatorname{id}_\mathbb{R}$, and an open map because for any open $U \subseteq \mathbb{R}$ we have $s_b^{-1}(s_b(U)) = U$ and $s_{1-b}^{-1}(s_b(U)) = U \cap (-\infty, 0)$, both open in $\mathbb{R}$. Hence each sheet $s_b(\mathbb{R})$ is an open subspace of $X$ homeomorphic to $\mathbb{R}$ via $s_b$.

## Description

This space is [locally a Euclidean half-line](locally-half-line.md), a [cut-point space](cut-point-space.md), [T₁](t1.md), [second countable](second-countable.md), [connected](connected.md), and [path connected](path-connected.md), but [not Hausdorff](t2.md), [not arc connected](arc-connected.md), and [not countable dense homogeneous](countable-dense-homogeneous.md).
