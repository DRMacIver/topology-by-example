---
name: A countable shrinking cover on a clopen subset
kind: general
concerns: {properties: [paracompact]}
status: lean
lean: TopologyByExample.clopen_countable_shrinking_refinement
---
## Statement

Let $C$ be a clopen subset of a topological space $X$. Suppose $(A_n)_{n \in \mathbb{N}}$ and $(B_n)_{n \in \mathbb{N}}$ are sequences of open subsets of $X$ such that $C \subseteq \bigcup_{n \in \mathbb{N}} A_n$ and $\overline{A_n} \subseteq B_n$ for every $n \in \mathbb{N}$. Then there exist open sets $V_n \subseteq C \cap B_n$ ($n \in \mathbb{N}$) whose union is $C$ and which form a locally finite family in $X$.

## Proof

For each $n \in \mathbb{N}$, define
$$V_n = C \cap \left(B_n \setminus \bigcup_{k < n} \overline{A_k}\right).$$
Because $C$ and $B_n$ are open and $\bigcup_{k < n} \overline{A_k}$ is a finite union of closed sets, each $V_n$ is open in $X$ and satisfies $V_n \subseteq C \cap B_n$.

To see that $\bigcup_{n \in \mathbb{N}} V_n = C$, let $x \in C$. Since $C \subseteq \bigcup_{n \in \mathbb{N}} A_n$, there is at least one $m$ with $x \in A_m \subseteq \overline{A_m}$. Letting $n$ be the least index with $x \in \overline{A_n}$, we have $x \in \overline{A_n} \subseteq B_n$ and $x \notin \overline{A_k}$ for all $k < n$, so $x \in V_n$.

To verify local finiteness in $X$, let $x \in X$. If $x \in C$, choose $m$ with $x \in A_m$; then $A_m$ is an open neighbourhood of $x$ disjoint from $V_n$ for all $n > m$, since $V_n$ is disjoint from $\overline{A_m} \supseteq A_m$. If $x \notin C$, then $X \setminus C$ is an open neighbourhood of $x$ (because $C$ is closed) disjoint from every $V_n$. Thus $(V_n)_{n \in \mathbb{N}}$ is locally finite in $X$. $\blacksquare$
