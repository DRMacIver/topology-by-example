---
value: false
status: lean
lean: TopologyByExample.CofiniteWithDiscreteTail.not_countablyMetacompactSpace
---
For each $n \in \mathbb{N}$, let $U_n = \mathbb{R} \cup \{n\} \subseteq X$. Each $U_n$ is open because $\mathbb{R} \setminus (U_n \cap \mathbb{R}) = \emptyset$ is finite, and $\mathcal{U} = \{U_n : n \in \mathbb{N}\}$ is a countable open cover of $X$.

Suppose for contradiction that $\mathcal{V}$ is a point-finite open refinement of $\mathcal{U}$. For each $n \in \mathbb{N}$, choose $V_n \in \mathcal{V}$ containing $n \in \mathbb{N} \subseteq X$. Since $\mathcal{V}$ refines $\mathcal{U}$, there is $m \in \mathbb{N}$ with $V_n \subseteq U_m$; as $n \in V_n \subseteq \mathbb{R} \cup \{m\}$, we have $m = n$, so $V_n \subseteq U_n$. In particular, the sets $V_n$ ($n \in \mathbb{N}$) are pairwise distinct, since $V_k = V_n$ implies $k \in V_n \subseteq U_n$ and hence $k = n$.

Each $V_n$ is nonempty and open, so $B_n = \mathbb{R} \setminus (V_n \cap \mathbb{R})$ is finite. The union $B = \bigcup_{n \in \mathbb{N}} B_n$ is therefore a countable subset of the uncountable set $\mathbb{R}$, so there exists $r \in \mathbb{R} \setminus B$. Then $r \in V_n$ for every $n \in \mathbb{N}$, contradicting the point-finiteness of $\mathcal{V}$ at $r$. Hence $X$ is not countably metacompact. $\blacksquare$
