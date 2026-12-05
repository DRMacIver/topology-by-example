---
name: Uniform-height cones and countable compactness
kind: transfer
operator: uniform-cone
rule: iff-all
property: countably-compact
status: lean
lean: TopologyByExample.UniformCone.countablyCompactSpace_iff
---
## Statement

The [uniform-height cone](../operators/uniform-cone.md) $C_u(X)$ is [countably compact](../properties/countably-compact.md) if and only if $X$ is countably compact.

## Proof

*If $X$ is countably compact.* Let $\{U_n : n \in \mathbb{N}\}$ be a countable open cover of $C_u(X)$, and pick $n_0$ with $v \in U_{n_0}$. Choose $\varepsilon > 0$ such that $\{z \in C_u(X) : h(z) < \varepsilon\} \subseteq U_{n_0}$. The closed set $S = \{z \in C_u(X) : h(z) \ge \varepsilon\}$ is homeomorphic to $X \times [\varepsilon, 1]$. Since $[\varepsilon, 1]$ is compact, [the product of a countably compact space and a compact space is countably compact](product-countably-compact-compact-factor.md), so $S$ is covered by finitely many of the sets $U_n$. Adjoining $U_{n_0}$ gives a finite subcover of $C_u(X)$.

*If $C_u(X)$ is countably compact.* The copy $X \times \{1\}$ at height $1$ is a closed subspace of $C_u(X)$ homeomorphic to $X$. Every countable open cover of $X \times \{1\}$ extends by $C_u(X) \setminus (X \times \{1\})$ to a countable open cover of $C_u(X)$ and therefore has a finite subcover, so $X$ is countably compact. $\blacksquare$
