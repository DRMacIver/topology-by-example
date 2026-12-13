---
name: If a countable power is limit-point compact, so is the space
kind: transfer
operator: countable-power
clauses:
  - [~result.limit-point-compact, arg1.limit-point-compact]
status: lean
lean: TopologyByExample.CorePowerTransfers.limitPointCompact_of_pi_nat
---
## Statement

If $X^{\mathbb{N}}$ is [limit-point compact](../properties/limit-point-compact.md), then $X$ is limit-point compact.

## Proof

Let $S \subseteq X$ be infinite, and let $\delta : X \to X^{\mathbb{N}}$ be the diagonal map $x \mapsto (x, x, \dots)$. Since $\delta$ is injective, $\delta(S)$ is infinite, so it has a limit point $y \in X^{\mathbb{N}}$.

*Case 1: there exist $a \in S$ and $k \in \mathbb{N}$ such that $y_k \ne a$ and $y_k \in \overline{\{a\}}$.* Then every neighbourhood of $y_k$ contains $a \in S \setminus \{y_k\}$, so $y_k$ is a limit point of $S$.

*Case 2: no such $a$ and $k$ exist.* We show that $y_0$ is a limit point of $S$. Let $U$ be a neighbourhood of $y_0$ in $X$. If $y = \delta(y_0)$, then $\pi_0^{-1}(U)$ is a neighbourhood of $y$ and therefore contains $\delta(a) \ne y$ for some $a \in S$; thus $a \in U \cap (S \setminus \{y_0\})$. Otherwise there is $k \in \mathbb{N}$ with $y_k \ne y_0$. If $y_0 \notin S$, then any $\delta(a) \in \pi_0^{-1}(U) \cap \delta(S)$ satisfies $a \in U \cap (S \setminus \{y_0\})$. If $y_0 \in S$, then by the case hypothesis $y_k \notin \overline{\{y_0\}}$, so $y_k$ has a neighbourhood $W$ not containing $y_0$. Then $\pi_0^{-1}(U) \cap \pi_k^{-1}(W)$ is a neighbourhood of $y$ and contains $\delta(a)$ for some $a \in S$, giving $a \in U \cap W$ and hence $a \in U \cap (S \setminus \{y_0\})$. $\blacksquare$
