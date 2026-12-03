---
name: Clopen separation from countable closed discrete covers
kind: general
concerns: {properties: [normal, zero-dimensional]}
status: lean
lean: TopologyByExample.exists_isClopen_separator_of_closed_discrete_cover
---
## Statement

Let $X$ be a [normal](../properties/normal.md) space such that $X = \bigcup_{n \in \mathbb{N}} D_n$, where every subset of each $D_n$ is closed in $X$. If $A, B \subseteq X$ are disjoint closed sets, then there is a clopen set $U \subseteq X$ containing $A$ and disjoint from $B$.

## Proof

*Extending a separation.* Suppose $C$ and $E$ are disjoint closed subsets of $X$, and fix $n \in \mathbb{N}$. Because $D_n \setminus E \subseteq D_n$ is closed in $X$ by hypothesis, the sets $C \cup (D_n \setminus E)$ and $E$ are disjoint closed sets. By normality, choose disjoint open neighbourhoods $G_0 \supseteq C \cup (D_n \setminus E)$ and $H_0 \supseteq E$; applying normality once more to shrink them gives open sets $G$ and $H$ with
$$C \cup (D_n \setminus E) \subseteq G \subseteq \overline{G} \subseteq G_0, \qquad E \subseteq H \subseteq \overline{H} \subseteq H_0.$$
Then $C' = \overline{G}$ and $E' = \overline{H}$ are disjoint closed sets whose interiors contain $C \cup (D_n \setminus E)$ and $E$, respectively. In particular, $C \subseteq \operatorname{int}(C')$, $E \subseteq \operatorname{int}(E')$, and $D_n \subseteq \operatorname{int}(C') \cup \operatorname{int}(E')$.

*Taking unions.* Starting with $C_0 = A$ and $E_0 = B$, apply the extension step recursively at each $n \in \mathbb{N}$ to obtain disjoint closed sets $C_{n+1}$ and $E_{n+1}$ with $C_n \subseteq \operatorname{int}(C_{n+1})$, $E_n \subseteq \operatorname{int}(E_{n+1})$, and $D_n \subseteq \operatorname{int}(C_{n+1}) \cup \operatorname{int}(E_{n+1})$. Put
$$U = \bigcup_{n \in \mathbb{N}} \operatorname{int}(C_n), \qquad V = \bigcup_{n \in \mathbb{N}} \operatorname{int}(E_n).$$
Both $U$ and $V$ are open. Because the sequences $(C_n)$ and $(E_n)$ are increasing, any point in $U \cap V$ would lie in $C_k \cap E_k$ for a sufficiently large common index $k$, contradicting disjointness; hence $U \cap V = \emptyset$. Since $D_n \subseteq U \cup V$ for every $n$ and $\bigcup_{n \in \mathbb{N}} D_n = X$, we have $U \cup V = X$, so $U = X \setminus V$ is clopen. Finally, $A = C_0 \subseteq \operatorname{int}(C_1) \subseteq U$ and $B = E_0 \subseteq \operatorname{int}(E_1) \subseteq V$, so $U$ is disjoint from $B$. $\blacksquare$
