---
name: Uniform cones with lexicographic height and compactness
kind: transfer
operator: pathless-cone
rule: iff-all
property: compact
status: lean
lean: TopologyByExample.PathlessCone.compactSpace_iff
---
## Statement

The [uniform cone with lexicographic height](../operators/pathless-cone.md) $C_K(X)$ is compact if and only if $X$ is compact.

## Proof

*If $X$ is compact.* Let $\mathcal{U}$ be an open cover of $C_K(X)$, and pick $U_0 \in \mathcal{U}$ containing the apex $v$. By the definition of the topology at $v$, there is $\varepsilon \in K$ with $\varepsilon > 0_K$ such that $\{z \in C_K(X) : h(z) < \varepsilon\} \subseteq U_0$. The complement $S = \{z \in C_K(X) : h(z) \ge \varepsilon\}$ is homeomorphic to $X \times [\varepsilon, 1_K]$. Because $[\varepsilon, 1_K]$ is a closed subset of the compact space $K$, it is compact, so $S$ is compact as a product of two compact spaces. Cover $S$ by finitely many members $U_1, \dots, U_k \in \mathcal{U}$; then $U_0, U_1, \dots, U_k$ cover $C_K(X)$.

*If $C_K(X)$ is compact.* The copy $X \times \{1_K\}$ at top height is a closed subspace of $C_K(X)$ homeomorphic to $X$, so $X$ is compact. $\blacksquare$
