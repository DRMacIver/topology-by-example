---
name: A meagre Hausdorff group with continuous right translations is a product of a nowhere dense set and a countable set
kind: general
status: lean
lean: TopologyByExample.DenseTranslates.exists_isNowhereDense_countable_mul_eq
concerns:
  properties: [second-category, t2]
---
## Statement

Let $G$ be a group with a [Hausdorff](../properties/t2.md) topology in which every right
translation $x \mapsto xg$ is continuous. If $G$ is meagre in itself (that is, not
[of second category](../properties/second-category.md)), then $G = A \cdot C$ for some nowhere
dense set $A \subseteq G$ and some countable set $C \subseteq G$.

## Proof

Write $G = \bigcup_n A_n$ with each $A_n$ nowhere dense. Then $G$ is infinite: a finite
Hausdorff space is discrete, and a nonempty discrete space is not meagre.

Call an open set $U$ *large* if finitely many right translates $U f^{-1}$ have dense union. In
an infinite Hausdorff group with continuous right translations, every large open set contains
two disjoint large open sets: choose a finite set $K$ of non-identity elements such that a dense
set of points is sent into $U$ by a right translation from $K$, take a maximal open subset of
$U$ disjoint from all its $K$-translates, and split $U$ into that set and the part of the union of
its translates lying in $U$. Iterating gives pairwise disjoint open sets $V_n$ and finite sets
$F_n$ such that $W_n = \bigcup_{f \in F_n} V_n f^{-1}$ is dense and open, so $G \setminus W_n$
is nowhere dense.

Put $D_n = A_n \cup (G \setminus W_{n+1})$ and $B_n = \bigcup_{f \in F_n} D_n f$, both nowhere
dense. Nowhere dense pieces in pairwise disjoint open sets have nowhere dense union, so
$$A = (G \setminus W_0) \cup \bigcup_n (V_n \cap B_n)$$
is nowhere dense. Let $C = \{1\} \cup \{f^{-1} : f \in \bigcup_n F_n\}$, a countable set.

Suppose $x \notin A \cdot C$. Then $x \in W_0$, since otherwise $x = x \cdot 1$ with $x \in A$. If
$x \in W_n$, say $xf \in V_n$ with $f \in F_n$, then $x \notin D_n$, for otherwise
$xf \in V_n \cap B_n \subseteq A$ and $x = (xf) f^{-1} \in A \cdot C$. Hence $x \in W_{n+1}$ and
$x \notin A_n$, for every $n$ by induction. This contradicts $x \in \bigcup_n A_n$.
$\blacksquare$
