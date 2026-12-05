---
name: Uniform-height cones and separability
kind: transfer
operator: uniform-cone
rule: iff-all
property: separable
status: lean
lean: TopologyByExample.UniformCone.separableSpace_iff
---
## Statement

The [uniform-height cone](../operators/uniform-cone.md) $C_u(X)$ is [separable](../properties/separable.md) if and only if $X$ is separable.

## Proof

*If $X$ is separable.* Let $D_X$ be a countable dense subset of $X$, and let $D_I = \mathbb{Q} \cap (0, 1]$, which is countable and dense in $(0, 1]$. Then $D = \{v\} \cup (D_X \times D_I)$ is countable. Every nonempty open subset $U$ of $C_u(X)$ either contains the apex $v \in D$, or lies in the open cylinder $X \times (0, 1]$ and meets the dense subset $D_X \times D_I$ of $X \times (0, 1]$. Hence $D$ is dense in $C_u(X)$.

*If $C_u(X)$ is separable.* Let $D$ be a countable dense subset of $C_u(X)$. Since $X \times (0, 1]$ is open in $C_u(X)$, the intersection $D' = D \cap (X \times (0, 1])$ is a countable dense subset of $X \times (0, 1]$. The first-coordinate projection $\pi_1 : X \times (0, 1] \to X$ is continuous and surjective, so $\pi_1(D')$ is a countable dense subset of $X$. $\blacksquare$
