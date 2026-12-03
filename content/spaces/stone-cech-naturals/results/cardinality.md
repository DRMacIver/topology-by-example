---
name: Cardinality
status: lean
lean: TopologyByExample.UltrafilterCardinalities.stoneCech
order: 10
---
## Statement

The space $\beta\mathbb{N}$ has cardinality $2^{\mathfrak{c}}$.

## Proof

Every ultrafilter on $\mathbb{N}$ is an element of $\mathcal{P}(\mathcal{P}(\mathbb{N}))$, so $|\beta\mathbb{N}| \le 2^{2^{\aleph_0}} = 2^{\mathfrak{c}}$.

For the reverse inequality, let $D$ be the countable set of all pairs $(F, H)$, where $F$ is a finite subset of $\mathbb{N}$ and $H$ is a finite family of finite subsets of $\mathbb{N}$. For each $A \subseteq \mathbb{N}$, define
$$
B_A = \{(F, H) \in D : F \cap A \in H\}.
$$

We show that the family $\{B_A : A \subseteq \mathbb{N}\}$ is independent: for any finite lists of pairwise distinct subsets $A_1, \dots, A_m$ and $C_1, \dots, C_k$ of $\mathbb{N}$, the intersection
$$
\bigcap_{i=1}^m B_{A_i} \cap \bigcap_{j=1}^k (D \setminus B_{C_j})
$$
is nonempty. For each pair $(i, j)$ with $1 \le i \le m$ and $1 \le j \le k$, choose an element $n_{i, j} \in \mathbb{N}$ belonging to one of $A_i$ and $C_j$ but not the other. Set $F = \{n_{i, j} : 1 \le i \le m,\; 1 \le j \le k\}$ and $H = \{F \cap A_1, \dots, F \cap A_m\}$. Then $F \cap A_i \in H$ for every $i$, while $F \cap C_j \ne F \cap A_i$ for all $i, j$ and hence $F \cap C_j \notin H$ for every $j$. Thus $(F, H)$ lies in the stated intersection.

Consequently, for every family $\mathcal{A} \subseteq \mathcal{P}(\mathbb{N})$, the collection $\{B_A : A \in \mathcal{A}\} \cup \{D \setminus B_A : A \notin \mathcal{A}\}$ has the finite intersection property and therefore extends (by Zorn's lemma) to an ultrafilter $u_{\mathcal{A}}$ on $D$. Distinct families $\mathcal{A} \ne \mathcal{A}'$ give distinct ultrafilters $u_{\mathcal{A}} \ne u_{\mathcal{A}'}$, since if $A \in \mathcal{A} \setminus \mathcal{A}'$ then $B_A \in u_{\mathcal{A}}$ whereas $D \setminus B_A \in u_{\mathcal{A}'}$. Because there are $|\mathcal{P}(\mathcal{P}(\mathbb{N}))| = 2^{\mathfrak{c}}$ families $\mathcal{A}$, there are at least $2^{\mathfrak{c}}$ ultrafilters on $D$. A bijection between the countable set $D$ and $\mathbb{N}$ transfers these to at least $2^{\mathfrak{c}}$ distinct ultrafilters on $\mathbb{N}$, giving $|\beta\mathbb{N}| = 2^{\mathfrak{c}}$. $\blacksquare$
