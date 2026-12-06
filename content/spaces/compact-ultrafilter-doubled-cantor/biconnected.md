---
value: true
status: lean
lean: TopologyByExample.CompactUltrafilterDoubledCantor.biconnectedSpace
---
## Proof

Because $X$ is [strongly connected](strongly-connected.md), it is connected. Every singleton in $X$ is closed, so $X$ is T₁. We show that every connected subset $S \subseteq X$ with at least two points satisfies $S \cap \mathbb{N} \in \mathcal{F}$.

Suppose for contradiction that $S$ is connected, has at least two points, and satisfies $S \cap \mathbb{N} \notin \mathcal{F}$. Then $A = \mathbb{N} \setminus S \in \mathcal{F}$. Because $S$ is connected, T₁, and has at least two points, no point of $S$ can be isolated in $S$.

*Step 1: $S \cap \mathbb{N} = \emptyset$.* If $k \in S \cap \mathbb{N}$, then $U = A \cup \{k\}$ is open in $X$ and $U \cap S = \{k\}$, making $k$ isolated in $S$, a contradiction.

*Step 2: $\infty \notin S$.* If $\infty \in S$, then $U = \{\infty\} \cup \mathbb{N}$ is open in $X$ and $U \cap S = \{\infty\}$ by Step 1, making $\infty$ isolated in $S$, a contradiction.

*Step 3: $S \subseteq \{b(c_0), d(c_0)\}$ for a single $c_0 \in C$.* By Steps 1 and 2, $S \subseteq C_{\mathrm{base}} \cup C_{\mathrm{dup}}$. For each $k \in \mathbb{N}$ and $a \in \{0, 1\}$, the set $U_{k, a} = \{b(c) : c(k) = a\} \cup \{d(c) : c(k) = a\} \cup A$ is open in $X$. Because $U_{k, 0}$ and $U_{k, 1}$ cover $S$ and are disjoint on $S$, connectedness of $S$ forces the $k$-th coordinate of every point of $S$ to be constant. Hence all points of $S$ share a single coordinate $c_0 \in C$.

*Step 4: contradiction.* Since $C_{\mathrm{base}}$ is open in $X$, if $b(c_0) \in S$ then $C_{\mathrm{base}} \cap S = \{b(c_0)\}$, making $b(c_0)$ isolated in $S$, a contradiction. Otherwise $S \subseteq \{d(c_0)\}$, contradicting that $S$ has at least two points.

Therefore every connected subset of $X$ with at least two points meets $\mathbb{N}$ in a member of $\mathcal{F}$. Since any two members of $\mathcal{F}$ intersect, no two disjoint connected subsets of $X$ can each have at least two points. Hence $X$ is biconnected. $\blacksquare$
