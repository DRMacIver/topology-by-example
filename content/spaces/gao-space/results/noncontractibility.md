---
name: Noncontractibility
order: 40
status: lean
lean: TopologyByExample.Gao.not_contractibleSpace
references:
  - {source: gao-2024, locator: 'Theorem 1'}
---
## Statement

Gao's space is not contractible.

## Proof

Suppose $H : I \times X \to X$ is a contraction from the identity map to the constant map with value $p \in X$, so that $H(0, y) = y$ and $H(1, y) = p$ for all $y \in X$. Fix a word $x \in X$ (for instance $x = z_0$). Because $I \times \{x\}$ is compact, its continuous image $H(I \times \{x\})$ is compact, so the lengths of its words are [bounded below](compact-subsets.md) by some integer $k$. Let $U_k = X \setminus K_{k-1}$ be the open set of words of length at least $k$. Since $H^{-1}(U_k)$ is an open subset of $I \times X$ containing $I \times \{x\}$ and $I$ is compact, the tube lemma yields an open neighbourhood $V$ of $x$ in $X$ with $I \times V \subseteq H^{-1}(U_k)$.

For each $y \in V$, the map $t \mapsto H(t, y)$ is a path from $y$ to $p$ whose values all have length at least $k$, so $y$ and $p$ [have the same support strictly below $k$](paths-above-a-cut.md). However, as shown in the proof of [hyperconnectedness](../hyperconnected.md), the nonempty open set $V$ contains all words of sufficiently large length. Choose an integer $m \ge 0$ large enough that $V$ contains every word of length $m$, that $-m - 1 < k$, and that $-m - 1$ is strictly smaller than every index in the support of $p$. The word $w$ of length $m$ with support $\{-m - 1\}$ satisfies $m \le m + 1 = -(-m - 1)$ and therefore lies in $V$. Its support strictly below $k$ contains $-m - 1$, whereas the support of $p$ does not, contradicting that $w$ and $p$ agree strictly below $k$. $\blacksquare$
