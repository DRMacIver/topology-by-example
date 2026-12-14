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

Call an open set $U$ *large* if there is a finite set $F$ such that the union of the right
translates $U f^{-1}$, $f \in F$, is dense. We show that every large open set $U$ contains two
disjoint large open sets $P$ and $Q$. Let $F$ witness that $U$ is large. As $G$ is infinite, there
is $s \in G$ with $s^{-1} \notin F$; then $K = sF$ is a finite set not containing the identity, and
$\bigcup_{k \in K} U k^{-1}$ is dense, being the image of $\bigcup_{f \in F} U f^{-1}$ under a
homeomorphism. Say that a set $A$ *avoids* $K$ if $Ak \cap A = \emptyset$ for every $k \in K$. By
Zorn's lemma there is a maximal open $P \subseteq U$ that avoids $K$; let
$Q = U \cap \bigcup_{k \in K} P k^{-1}$. Then $Q$ is open, and disjoint from $P$ since $P$ avoids
$K$.

*$P$ is large.* Let $L = \{1\} \cup K \cup K^{-1}$; we show that $P$ is large with the finite set
$FL$. Let $O$ be nonempty open, and choose $x \in O$ and $f \in F$ with $xf \in U$. Each $k \in K$
differs from the identity, so by the Hausdorff property and continuity of right translations
there is an open $V \ni xf$ with $Vk \cap V = \emptyset$ for all $k \in K$. Suppose no point $y$
of the open set $N = \{y \in U \cap V : y f^{-1} \in O\}$ has $yl \in P$ for some $l \in L$. Then
$P \cup N$ is open, lies in $U$ and avoids $K$: for $a \in P$, $y \in N$ and $k \in K$ we have
$ak \ne y$ since $yk^{-1} \notin P$, $yk \ne a$ since $yk \notin P$, and $yk \notin N$ since
$N \subseteq V$. By maximality $N \subseteq P$, so $xf \in N$ has $xf \cdot 1 \in P$, a
contradiction. So some $y \in N$ and $l \in L$ have $yl \in P$, and then $y f^{-1} \in O$ is sent
into $P$ by right multiplication with $fl \in FL$.

*$Q$ is large.* Let $E$ witness that $P$ is large; we use the finite set $EK$. Let $O$ be nonempty
open, and choose $x \in O$ and $e \in E$ with $xe \in P$. The open set
$N = \{w : w(es)^{-1} \in O \text{ and } w(es)^{-1}e \in P\}$ contains $xes$, so, $U$ being large,
some $w \in N$ and $f \in F$ have $wf \in U$. Put $z = w(es)^{-1} \in O$ and $k = sf \in K$. Then
$z \cdot ek = wf \in U$ and $z \cdot ek \cdot k^{-1} = ze \in P$, so $z \cdot ek \in Q$.

Starting from the large set $G$ and splitting repeatedly, each time keeping the first piece
$V_n = P$ and continuing inside the second, gives pairwise disjoint open sets $V_n$ and finite
sets $F_n$ such that $W_n = \bigcup_{f \in F_n} V_n f^{-1}$ is dense and open, so $G \setminus W_n$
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
