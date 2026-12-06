---
value: true
status: lean
lean: TopologyByExample.UltrafilterCantorChain.biconnectedSpace
---
## Proof

Because $X$ is [strongly connected](strongly-connected.md), it is connected. Every singleton in $X$ is closed, so $X$ is T₁. We show that every connected subset $S \subseteq X$ with at least two points satisfies $S \cap \mathbb{N} \in \mathcal{F}$.

Suppose for contradiction that $S$ is connected, has at least two points, and satisfies $S \cap \mathbb{N} \notin \mathcal{F}$. Then $A = \mathbb{N} \setminus S \in \mathcal{F}$. Because $S$ is connected, T₁, and has at least two points, no point of $S$ can be isolated in $S$.

*Step 1: $S \cap \mathbb{N} = \emptyset$.* If $k \in S \cap \mathbb{N}$, then $U = A \cup \{k\}$ is open in $X$ and $U \cap S = \{k\}$, making $k$ isolated in $S$, a contradiction.

*Step 2: $\infty \notin S$.* If $\infty \in S$, then $U = \{\infty\} \cup \mathbb{N}$ is open in $X$ and $U \cap S = \{\infty\}$ by Step 1, making $\infty$ isolated in $S$, a contradiction.

*Step 3: $S \subseteq \{\ell_{m, c_0} : m \in \mathbb{N}\}$ for a single $c_0 \in C$.* By Steps 1 and 2, $S \subseteq \mathbb{N} \times C$. For any open subset $W \subseteq C$, the set $\{\ell_{m, c} : m \in \mathbb{N},\, c \in W\} \cup A$ is open in $X$. Applying this to $W_{k, 0} = \{c \in C : c(k) = 0\}$ and $W_{k, 1} = \{c \in C : c(k) = 1\}$ for each $k \in \mathbb{N}$ produces two open sets covering $S$ whose intersection $A$ is disjoint from $S$. Connectedness of $S$ forces all points of $S$ to share a single Cantor coordinate $c_0 \in C$.

*Step 4: contradiction.* Choose $\ell_{m_0, c_0} \in S$. We exhibit an open subset $U \subseteq X$ with $U \cap S = \{\ell_{m_0, c_0}\}$:

- If $m_0 = 0$, take $U = \{\ell_{0, c} : c \in C\} \cup \{\ell_{1, c} : c \in C \setminus \{c_0\}\} \cup A$.
- If $m_0 = 2k + 1$ is odd, take $U = O_k$.
- If $m_0 = 2k + 2$ is positive and even, take $U = \{\ell_{2k+2, c} : c \in C\} \cup \{\ell_{2k+1, c}, \ell_{2k+3, c} : c \in C \setminus \{c_0\}\}$.

In each case $U$ is open in $X$ and isolates $\ell_{m_0, c_0}$ in $S$, a contradiction.

Therefore every connected subset of $X$ with at least two points meets $\mathbb{N}$ in a member of $\mathcal{F}$. Since any two members of $\mathcal{F}$ intersect, no two disjoint connected subsets of $X$ can each have at least two points. Hence $X$ is biconnected. $\blacksquare$
