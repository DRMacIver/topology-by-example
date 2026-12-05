---
name: Uniform-height cones and σ-compactness
kind: transfer
operator: uniform-cone
rule: iff-all
property: sigma-compact
status: lean
lean: TopologyByExample.UniformCone.sigmaCompactSpace_iff
---
## Statement

The [uniform-height cone](../operators/uniform-cone.md) $C_u(X)$ is [σ-compact](../properties/sigma-compact.md) if and only if $X$ is σ-compact.

## Proof

*If $X$ is σ-compact.* Write $X = \bigcup_{m \in \mathbb{N}} K_m$ where each $K_m$ is compact. Replacing $K_m$ by $K_0 \cup \dots \cup K_m$, we may assume that $K_0 \subseteq K_1 \subseteq \cdots$. For each $n \in \mathbb{N}$, the product $K_n \times [1/(n + 1), 1]$ is compact, so its image $C_n = \{v\} \cup (K_n \times [1/(n + 1), 1])$ in $C_u(X)$ is compact. The sets $C_n$ cover $C_u(X)$: the apex $v$ lies in $C_0$, and any point $(x, t)$ satisfies $x \in K_m$ for some $m$ and $1/(k + 1) \le t$ for some $k$, hence lies in $C_{\max(m, k)}$. Thus $C_u(X)$ is σ-compact.

*If $C_u(X)$ is σ-compact.* The copy $X \times \{1\}$ at height $1$ is a closed subspace of $C_u(X)$ homeomorphic to $X$. Intersecting a countable compact covering of $C_u(X)$ with $X \times \{1\}$ yields a countable compact covering of $X \times \{1\}$, so $X$ is σ-compact. $\blacksquare$
