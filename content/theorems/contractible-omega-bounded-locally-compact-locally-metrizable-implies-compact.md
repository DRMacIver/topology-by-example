---
name: Contractible ω-bounded locally compact locally metrizable spaces are compact
kind: implication
hypotheses:
  - contractible
  - omega-bounded
  - locally-compact
  - locally-metrizable
conclusion: compact
status: lean
lean: TopologyByExample.compact_of_contractible_omegaBounded_locallyCompact_locallyMetrizable
---
## Statement

Every [contractible](../properties/contractible.md), [ω-bounded](../properties/omega-bounded.md), [locally compact](../properties/locally-compact.md), [locally metrizable](../properties/locally-metrizable.md) space is [compact](../properties/compact.md).

## Proof

Let $X$ be such a space. By contractibility, there are a point $x_0 \in X$ and a homotopy $H : I \times X \to X$ such that $H(0, x) = x$ and $H(1, x) = x_0$ for all $x \in X$. Define
$$A = \{t \in I : \text{there exists a compact } K \subseteq X \text{ with } H(t, x) \in K \text{ for all } x \in X\}.$$
We show that $A$ is both open and closed in $I$.

*Claim 1: every compact subset $C \subseteq X$ is contained in the closure of a countable subset of $X$.* For each $x \in X$, local metrizability gives a metrizable neighbourhood $S_x$ of $x$, and local compactness gives a compact neighbourhood $K_x$ of $x$ with $K_x \subseteq S_x$. Being compact and metrizable, $K_x$ is second countable. Since $C$ is compact, finitely many interiors $\operatorname{int}(K_{x_1}), \dots, \operatorname{int}(K_{x_m})$ cover $C$. For each $j$, the subspace $C \cap K_{x_j}$ of $K_{x_j}$ is second countable and hence separable, so it lies in the closure of a countable subset $D_j \subseteq X$. The finite union $D = \bigcup_{j=1}^m D_j$ is countable and satisfies $C \subseteq \overline{D}$.

*$A$ is open in $I$.* Because $I$ is first countable, it suffices to show that $I \setminus A$ is sequentially closed. Let $(t_n)_{n \in \mathbb{N}}$ be a sequence in $I \setminus A$ converging to $a \in I$, and suppose for a contradiction that $a \in A$, witnessed by a compact set $K \subseteq X$ with $H(\{a\} \times X) \subseteq K$. By local compactness, there is a compact set $L \subseteq X$ with $K \subseteq \operatorname{int}(L)$. Since each $t_n \notin A$, we can pick $x_n \in X$ with $H(t_n, x_n) \notin L$. Put $C = \overline{\{x_n : n \in \mathbb{N}\}}$; by ω-boundedness, $C$ is compact. Because $H(\{a\} \times C) \subseteq K \subseteq \operatorname{int}(L)$ and $H$ is continuous, the generalised tube lemma gives open sets $U \subseteq I$ and $W \subseteq X$ with $a \in U$, $C \subseteq W$, and $H(U \times W) \subseteq \operatorname{int}(L)$. For sufficiently large $n$ we have $t_n \in U$ and $x_n \in C \subseteq W$, giving $H(t_n, x_n) \in \operatorname{int}(L) \subseteq L$, a contradiction.

*$A$ is closed in $I$.* Let $(t_n)_{n \in \mathbb{N}}$ be a sequence in $A$ converging to $a \in I$. For each $n$, pick a compact set $K_n \subseteq X$ with $H(\{t_n\} \times X) \subseteq K_n$. By Claim 1, each $K_n$ lies in the closure of a countable set $D_n \subseteq X$. The union $D = \bigcup_{n=0}^\infty D_n$ is countable, so $\overline{D}$ is compact by ω-boundedness. For every $x \in X$, continuity of $H$ gives $H(t_n, x) \to H(a, x)$, and each $H(t_n, x) \in K_n \subseteq \overline{D}$, so $H(a, x) \in \overline{D}$. Thus $a \in A$.

Since $1 \in A$ (witnessed by $\{x_0\}$) and $I$ is connected, the clopen set $A$ equals $I$. In particular $0 \in A$, giving a compact set $K \subseteq X$ with $x = H(0, x) \in K$ for all $x \in X$. Therefore $X = K$ is compact. $\blacksquare$
