---
name: Uniform-height cones and the Lindelöf property
kind: transfer
operator: uniform-cone
rule: iff-all
property: lindelof
status: lean
lean: TopologyByExample.UniformCone.lindelofSpace_iff
---
## Statement

The [uniform-height cone](../operators/uniform-cone.md) $C_u(X)$ is [Lindelöf](../properties/lindelof.md) if and only if $X$ is Lindelöf.

## Proof

*If $X$ is Lindelöf.* Let $\mathcal{U}$ be an open cover of $C_u(X)$, and pick $U_0 \in \mathcal{U}$ containing the apex $v$. Choose $\varepsilon > 0$ such that $\{z \in C_u(X) : h(z) < \varepsilon\} \subseteq U_0$. The closed set $S = \{z \in C_u(X) : h(z) \ge \varepsilon\}$ is homeomorphic to $X \times [\varepsilon, 1]$. Since $[\varepsilon, 1]$ is compact, [the product of a Lindelöf space and a compact space is Lindelöf](product-lindelof-compact-factor.md), so $S$ is Lindelöf and is covered by a countable subfamily $\mathcal{V} \subseteq \mathcal{U}$. Then $\{U_0\} \cup \mathcal{V}$ is a countable subcover of $C_u(X)$.

*If $C_u(X)$ is Lindelöf.* The copy $X \times \{1\}$ at height $1$ is a closed subspace of $C_u(X)$ homeomorphic to $X$. Every open cover of $X \times \{1\}$ extends by $C_u(X) \setminus (X \times \{1\})$ to an open cover of $C_u(X)$ and therefore has a countable subcover, so $X$ is Lindelöf. $\blacksquare$
