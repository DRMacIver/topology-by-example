---
value: false
status: lean
lean: TopologyByExample.ScatteredOmegaOneNatTail.not_countablyMetacompactSpace
---
Consider the countable open cover $\mathcal{G} = \{G_n : n \in \mathbb{N}\}$ of $X$, where $G_n = B \cup \{k \in \mathbb{N} : k \le n\}$. Suppose for contradiction that $\mathcal{V}$ is a point-finite open refinement of $\mathcal{G}$.

For each $n \in \mathbb{N}$, choose $V_n \in \mathcal{V}$ with $n \in V_n$. By condition (2) in the definition of open sets in $X$, every $V_n$ contains $0 \in \mathbb{N}$. Because $\mathcal{V}$ is point-finite at $0 \in \mathbb{N}$, the set $\mathcal{F} = \{V \in \mathcal{V} : 0 \in V\}$ is finite. For each $V \in \mathcal{F}$, choose $k(V) \in \mathbb{N}$ such that $V \subseteq G_{k(V)}$, and set
$$N = 1 + \max(\{0\} \cup \{k(V) : V \in \mathcal{F}\}).$$
Since $V_N \in \mathcal{F}$, we have $N \in V_N \subseteq G_{k(V_N)}$, which forces $N \le k(V_N) < N$, a contradiction. Therefore $\mathcal{G}$ has no point-finite open refinement, and $X$ is not countably metacompact. $\blacksquare$
