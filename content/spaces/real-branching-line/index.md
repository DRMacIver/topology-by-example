---
name: Real-branching line
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.RealBranchingLine
  module: TopologyByExample.Spaces.FrontierSpaces3
forms:
  subject: the real-branching line
---
## Definition

Take one copy of $\mathbb{R}$ for each index $i \in \mathbb{R}$, and identify the points with the same negative coordinate $t < 0$ across all copies. Write $c_i : \mathbb{R} \to X$ for the inclusion of the $i$-th branch and $p : X \to \mathbb{R}$ for the projection to the real coordinate. Equip $X$ with the final topology induced by the inclusions $c_i$: a set $U \subseteq X$ is open if and only if $c_i^{-1}(U)$ is open in $\mathbb{R}$ for every $i \in \mathbb{R}$.

The projection $p$ is continuous because $c_i^{-1}(p^{-1}(V)) = V$ for every open $V \subseteq \mathbb{R}$ and every $i \in \mathbb{R}$. Each inclusion $c_i$ is continuous by definition, injective since $p \circ c_i = \operatorname{id}_\mathbb{R}$, and an open map because for any open $U \subseteq \mathbb{R}$ we have $c_i^{-1}(c_i(U)) = U$ and $c_j^{-1}(c_i(U)) = U \cap (-\infty, 0)$ for $j \neq i$, all open in $\mathbb{R}$. Hence each branch $c_i(\mathbb{R})$ is an open subspace of $X$ homeomorphic to $\mathbb{R}$ via $c_i$.

## Description

This space is [locally a Euclidean half-line](locally-half-line.md), a [cut-point space](cut-point-space.md), [T₁](t1.md), and [connected](connected.md), but [not Hausdorff](t2.md) and [does not have countable extent](countable-extent.md).
