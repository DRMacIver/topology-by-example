---
name: Dowker's characterization of countable paracompactness
kind: general
status: lean
lean: TopologyByExample.countablyParacompactSpace_iff_normalSpace_prod_unitInterval
concerns:
  properties: [normal, countably-paracompact]
references:
  - {source: willard, locator: "Theorem 21.4"}
---
## Statement

A [normal](../properties/normal.md) space $X$ is
[countably paracompact](../properties/countably-paracompact.md) if and only if
$X \times I$ is normal.

## Proof

*If $X \times I$ is normal.* Let $(F_n)_{n \in \mathbb{N}}$ be a decreasing
sequence of closed subsets of $X$ with $\bigcap_{n \in \mathbb{N}} F_n = \emptyset$,
and set
$$
A = \bigcup_{n \in \mathbb{N}} \bigl(F_n \times \{1/(n+1)\}\bigr), \qquad B = X \times \{0\}.
$$
Each set $F_n \times \{1/(n+1)\}$ is closed in $X \times I$, and the family is
locally finite: given $(x, t) \in X \times I$, choose $N$ with $x \notin F_N$;
because the sets $F_n$ decrease, the open neighbourhood
$(X \setminus F_N) \times I$ of $(x, t)$ meets only terms with $n < N$. Thus
$A$ and $B$ are disjoint closed subsets of $X \times I$.

By normality of $X \times I$, there is an open set $W \subseteq X \times I$
containing $A$ whose closure misses $B$. Put
$$
G_n = \{x \in X : (x, 1/(n+1)) \in W\}.
$$
Each $G_n$ is open in $X$ and contains $F_n$. If $x \in \bigcap_n \overline{G_n}$,
then $(x, 1/(n+1)) \in \overline{W}$ for every $n$, and hence the limit
$(x, 0)$ lies in $\overline{W} \cap B$, a contradiction. Thus
$\bigcap_n \overline{G_n} = \emptyset$, so $X$ is countably paracompact by the
[closed-sequence criterion](countably-paracompact-closed-sequence-criterion.md).

*If $X$ is normal and countably paracompact.* Let $A$ and $B$ be disjoint
closed subsets of $X \times I$. Fix a countable base for $I$ and list all
finite unions of its members (including $\emptyset$) as
$(H_i)_{i \in \mathbb{N}}$. For each $x \in X$, write
$A_x = \{t \in I : (x, t) \in A\}$ and $B_x = \{t \in I : (x, t) \in B\}$. For
each $i \in \mathbb{N}$, define
$$
U_i = \{x \in X : A_x \subseteq H_i \text{ and } B_x \cap \overline{H_i} = \emptyset\}.
$$

The complement $X \setminus U_i$ is the projection onto $X$ of the closed set
$(A \cap (X \times (I \setminus H_i))) \cup (B \cap (X \times \overline{H_i}))$;
because $I$ is compact, the projection $X \times I \to X$ is closed, so each
$U_i$ is open. For every $x \in X$, the fibres $A_x$ and $B_x$ are disjoint
closed subsets of the compact regular space $I$; covering $A_x$ by finitely
many basic open sets whose closures miss $B_x$ produces an index $i$ with
$x \in U_i$. Hence $(U_i)_{i \in \mathbb{N}}$ is a countable open cover of $X$.

By countable paracompactness, $(U_i)_{i \in \mathbb{N}}$ has a locally finite
open refinement $(V_j)_{j \in J}$; for each $j \in J$, pick $i(j) \in \mathbb{N}$
with $V_j \subseteq U_{i(j)}$. Since $X$ is normal, the point-finite open cover
$(V_j)_{j \in J}$ admits an open shrinking $(W_j)_{j \in J}$ covering $X$ with
$\overline{W_j} \subseteq V_j$ for all $j$. Then
$$
W = \bigcup_{j \in J} (W_j \times H_{i(j)})
$$
is open in $X \times I$ and contains $A$. Because $(W_j)_{j \in J}$ is locally
finite in $X$, the family $(W_j \times H_{i(j)})_{j \in J}$ is locally finite
in $X \times I$, so
$$
\overline{W} = \bigcup_{j \in J} (\overline{W_j} \times \overline{H_{i(j)}}).
$$
For every $j \in J$, $\overline{W_j} \subseteq V_j \subseteq U_{i(j)}$, so
$\overline{W_j} \times \overline{H_{i(j)}}$ is disjoint from $B$. Hence $W$ and
$(X \times I) \setminus \overline{W}$ are disjoint open sets separating $A$
and $B$. $\blacksquare$
