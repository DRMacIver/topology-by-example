---
value: true
status: lean
lean: TopologyByExample.CompactUltrafilterCantor.biconnectedSpace
---
## Proof

We show that $X$ is T₁ and connected, and that every connected subset $S \subseteq X$ with at least two points satisfies $S \cap \mathbb{N} \in \mathcal{F}$.

*Claim 1: $X$ is T₁.* For each $x \in C$ and open $B \subseteq C$, the set $\{(x', y') \in Y : x' = x \implies y' \in B\}$ is open in $(Y, \tau)$, so every singleton in $Y$ is closed in $Y$. For $p_0 \in Y$, the complement $X \setminus \{\iota(p_0)\}$ meets $\mathbb{N}$ in all of $\mathbb{N} \in \mathcal{F}$ and has $\iota$-preimage $Y \setminus \{p_0\}$, hence is open. Likewise $X \setminus \{\infty\}$ and $X \setminus \{m\}$ (for $m \in \mathbb{N}$) satisfy conditions 1–4 because $\mathcal{F}$ is free, so every singleton in $X$ is closed.

*Claim 2: Every clopen subset $W \subseteq Y$ containing $(x, y)$ also contains $(x, c_{\top})$.* Fix $x \in C$. Because $z \mapsto (x, z)$ is continuous from $C$ to $(Y, \tau)$, the sets $S_1 = \{z \in C : (x, z) \in W\}$ and $S_2 = \{z \in C : (x, z) \notin W\}$ are closed in the compact space $C$, so $g(S_1)$ and $g(S_2)$ are compact and hence closed subsets of $\mathbb{R}$ covering $I$. If $t \in g(S_1) \cap g(S_2)$, choose $y_1 \in S_1$ and $y_2 \in S_2$ with $g(y_1) = g(y_2) = t$. Openness of $W$ at $(x, y_1)$ and of $Y \setminus W$ at $(x, y_2)$ yields open neighbourhoods $A_1, A_2 \subseteq C$ of $x$ and $J_1, J_2 \subseteq \mathbb{R}$ of $t$ with $(A_1 \setminus \{x\}) \times g^{-1}(J_1) \subseteq W$ and $(A_2 \setminus \{x\}) \times g^{-1}(J_2) \subseteq Y \setminus W$. Because $C$ has no isolated points, $A_1 \cap A_2$ contains some $x' \ne x$, giving $(x', y_1) \in W \cap (Y \setminus W)$, a contradiction. By connectedness of $I$ and $g(y) \in g(S_1)$, we get $1 \in g(S_1)$, whence $(x, c_{\top}) \in W$.

*Connectedness of $X$.* Let $U \subseteq X$ be clopen. Since $\mathcal{F}$ is an ultrafilter, exactly one of $U \cap \mathbb{N}$ and $(X \setminus U) \cap \mathbb{N}$ belongs to $\mathcal{F}$. Let $V \in \{U, X \setminus U\}$ be the one with $V \cap \mathbb{N} \notin \mathcal{F}$. By condition 1, $V \cap \mathbb{N} = \emptyset$; by condition 2 and freeness of $\mathcal{F}$, $\infty \notin V$; and by condition 4, $\iota(x, c_{\top}) \notin V$ for every $x \in C$. Because $\iota^{-1}(V)$ is clopen in $(Y, \tau)$ and avoids $C \times \{c_{\top}\}$, Claim 2 forces $\iota^{-1}(V) = \emptyset$. Thus $V = \emptyset$, so $U = \emptyset$ or $U = X$.

*Claim 3: $(Y, \tau)$ is totally disconnected.* The first projection $\pi_1 : (Y, \tau) \to C$ is continuous, so any connected subset $T \subseteq Y$ lies inside $\{x\} \times C$ for a single $x \in C$. If $(x, y_1), (x, y_2) \in T$ with $y_1 \ne y_2$, pick $k \in \mathbb{N}$ with $y_1(k) \ne y_2(k)$; then the open sets $\{(x', y') : x' = x \implies y'(k) = y_1(k)\}$ and $\{(x', y') : x' = x \implies y'(k) \ne y_1(k)\}$ cover $T$, are disjoint on $T$, and separate $(x, y_1)$ from $(x, y_2)$, a contradiction.

*Biconnectedness of $X$.* Let $S \subseteq X$ be connected with at least two points, and suppose for contradiction that $S \cap \mathbb{N} \notin \mathcal{F}$. Then $A = \mathbb{N} \setminus S \in \mathcal{F}$. Because $S$ is T₁, connected, and has at least two points, no point of $S$ is isolated in $S$.

- If $k \in S \cap \mathbb{N}$, then $U = A \cup \{k\}$ is open in $X$ and $U \cap S = \{k\}$, contradicting that $k$ is not isolated in $S$. Hence $S \cap \mathbb{N} = \emptyset$.
- If $\infty \in S$, then $U = \{\infty\} \cup \mathbb{N}$ is open in $X$ and $U \cap S = \{\infty\}$, a contradiction. Hence $\infty \notin S$.
- Thus $S \subseteq \iota(Y)$. For every open $V \subseteq (Y, \tau)$, the set $\iota(V) \cup A$ is open in $X$ and meets $S$ in $\iota(V) \cap S$. Therefore $\iota^{-1}(S)$ is connected in $(Y, \tau)$. By Claim 3, $\iota^{-1}(S)$ has at most one point, so $S$ has at most one point, a contradiction.

Hence every connected subset of $X$ with at least two points meets $\mathbb{N}$ in a member of $\mathcal{F}$. Because any two members of $\mathcal{F}$ intersect, no two disjoint connected subsets of $X$ can each have at least two points. Therefore $X$ is biconnected. $\blacksquare$
