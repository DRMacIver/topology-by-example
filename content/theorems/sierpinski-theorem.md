---
name: Sierpiński's theorem on countable partitions of continua
kind: general
status: lean
lean: IsPreconnected.subsingleton_setOf_inter_nonempty
concerns:
  properties: [compact, connected]
references:
  - {source: willard, locator: "28E", note: "no continuum is a union of countably many disjoint closed sets"}
---
## Statement

Let $X$ be a Hausdorff space and $C \subseteq X$ a compact
[connected](../properties/connected.md) set. Let $(F_i)_{i \in I}$ be a family,
indexed by a countable set $I$, of pairwise disjoint closed subsets of $X$ whose
union contains $C$. Then $C$ meets at most one of the sets $F_i$.

## Proof

We first prove a boundary bumping lemma, then use it to shrink a compact connected set, step by step, so that it avoids each $F_k$ in turn while still meeting two of the sets. A point in all the resulting sets then gives a contradiction.

*Boundary bumping.* Let $D \subseteq X$ be compact and connected, let $U$ be an open set meeting $D$, and let $x \in D \setminus U$. We show that the component $E$ of $x$ in $D \setminus U$ (the union of the connected subsets of $D \setminus U$ containing $x$) meets $\overline{U}$. Suppose not.

The set $D \setminus U$ is closed in $D$, so it is compact and Hausdorff. By the theorem that
[in a compact Hausdorff space the component of a point is the intersection of the clopen sets containing it](compact-t2-component-quasi-component.md),
$E$ is the intersection of the sets open and closed in $D \setminus U$ that contain $x$. This intersection misses $T = (D \setminus U) \cap \overline{U}$, which is closed in $D \setminus U$ and so compact. So the complements in $D \setminus U$ of these sets are open in $D \setminus U$ and cover $T$, and finitely many of them cover $T$. The intersection $G$ of the corresponding open and closed sets ($G = D \setminus U$ if none is needed) is open and closed in $D \setminus U$, contains $x$ and misses $\overline{U}$.

The set $G$ is closed in the compact set $D \setminus U$, so it is compact, and so closed in $X$. Since $G$ is open in $D \setminus U$, we have $G = O \cap (D \setminus U)$ for some open $O \subseteq X$. The open sets $O \setminus \overline{U}$ and $X \setminus G$ cover $D$: a point of $D$ in $G$ lies in $O$ and not in $\overline{U}$. Their intersection misses $D$: a point of $D$ in $O$ but not in $\overline{U}$ lies in $O \cap (D \setminus U) = G$. Since $D$ is connected, it lies in one of them. It does not lie in $O \setminus \overline{U}$, since it meets $U$, and it does not lie in $X \setminus G$, since $x \in G$. This contradiction shows that $E$ meets $\overline{U}$.

*The inductive step.* Let $D \subseteq C$ be compact and connected, meeting two distinct sets $F_i$ and $F_j$, and let $k \in I$. We find a compact connected set $E \subseteq D$ that misses $F_k$ and still meets two of the sets $F_l$. If $D$ misses $F_k$, take $E = D$. Otherwise some $m \ne k$ has $D \cap F_m$ nonempty, since one of $i$ and $j$ differs from $k$.

The compact sets $D \cap F_k$ and $D \cap F_m$ are disjoint, so in the Hausdorff space $X$ they have disjoint open neighbourhoods $U \supseteq D \cap F_k$ and $V \supseteq D \cap F_m$. Choose $x \in D \cap F_m$; then $x \notin U$. Let $E$ be the component of $x$ in $D \setminus U$. By boundary bumping, $E$ meets $\overline{U}$ at some point $y$. The set $E$ is closed, since its closure is a connected subset of the closed set $D \setminus U$ containing $x$, so $E$ is compact. It misses $F_k$, since $D \cap F_k \subseteq U$. It meets $F_m$ at $x$, and $y \in D \subseteq C$ lies in some $F_l$. Since $V$ is open and disjoint from $U$, it is disjoint from $\overline{U}$, so $y \notin V \supseteq D \cap F_m$, and $l \ne m$. So $E$ meets both $F_m$ and $F_l$.

*The theorem.* Suppose that $C$ meets $F_i$ and $F_j$ with $i \ne j$. Then $I$ is countable and nonempty, so there is a surjection $e : \mathbb{N} \to I$. Put $E_0 = C$, and given a compact connected set $E_n \subseteq C$ meeting two of the sets, let $E_{n+1} \subseteq E_n$ be the set the inductive step gives for $k = e(n)$. The sets $E_n$ are nonempty, closed and decreasing in the compact set $C$, so some point $p$ lies in all of them. Since $p \in C$, it lies in some $F_k$, with $k = e(n)$; but $p \in E_{n+1}$, which misses $F_{e(n)}$. This contradiction proves the theorem. $\blacksquare$

Taking $C = X$: a compact connected Hausdorff space, such as $[0, 1]$, is not the union of countably many pairwise disjoint closed sets of which at least two are nonempty. This is Sierpiński's theorem.
