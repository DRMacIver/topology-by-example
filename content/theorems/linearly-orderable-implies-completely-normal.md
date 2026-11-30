---
name: Linearly orderable spaces are completely normal
kind: implication
hypotheses: [linearly-orderable]
conclusion: completely-normal
status: lean
lean: OrderTopology.completelyNormalSpace
lean_proof: "by obtain ⟨o, h⟩ := h1; have : OrderTopology X := h; exact OrderTopology.completelyNormalSpace"
---
## Statement

Every [linearly orderable](../properties/linearly-orderable.md) space is
[completely normal](../properties/completely-normal.md).

## Proof

Let $<$ be a linear order on $X$ whose order topology is the topology of $X$. For
points $y, z$ write $[y \wedge z, y \vee z]$ for the closed interval between them
(whichever is smaller first). A set $S$ is *convex* if it contains every point
between two of its points.

*Convex components.* For $Y \subseteq X$ and $y \in Y$ let $C_Y(y)$ be the set of
$z$ with $[y \wedge z, y \vee z] \subseteq Y$. It is convex, contains $y$, lies in
$Y$, and contains every convex subset of $Y$ that contains $y$. Since the
interval between $x$ and $z$ lies in the union of the intervals between $x$ and
$y$ and between $y$ and $z$, the relation $z \in C_Y(y)$ is an equivalence
relation on $Y$, so the sets $C_Y(y)$ partition $Y$.

Let $A$ and $B$ be separated: $\overline{A} \cap B = \emptyset = A \cap \overline{B}$.
Put
$$K = \bigcup_{a \in A} C_{X \setminus B}(a), \qquad L = \bigcup_{b \in B} C_{X \setminus A}(b), \qquad M = K \cap L.$$
Then $A \subseteq K \subseteq X \setminus B$ and $B \subseteq L \subseteq X \setminus A$,
so $M$ meets neither $A$ nor $B$.

*Claim 1: if $z \in C_{X \setminus B}(a) \cap C_{X \setminus A}(b)$ with $a \in A$
and $b \in B$, then $z$ lies strictly between $a$ and $b$.* We have $z \ne a$ and
$z \ne b$, since $z \notin A \cup B$. If $a$ and $b$ were both below $z$, then
either $b$ lies between $a$ and $z$, contradicting
$[a \wedge z, a \vee z] \cap B = \emptyset$, or $a$ lies between $b$ and $z$,
contradicting $[b \wedge z, b \vee z] \cap A = \emptyset$. Reversing the order,
they are not both above $z$ either.

Choose a set $C \subseteq M$ containing exactly one point of each convex component
$C_M(m)$, $m \in M$, and put
$$U = \bigcup_{a \in A} C_{X \setminus (B \cup C)}(a), \qquad V = \bigcup_{b \in B} C_{X \setminus (A \cup C)}(b).$$
These are well defined, since $C \cap (A \cup B) = \emptyset$.

*Claim 2: $U \cap V = \emptyset$.* Let $z \in C_{X \setminus (B \cup C)}(a) \cap
C_{X \setminus (A \cup C)}(b)$. Then $z \in M$, so by Claim 1, reversing the
order if necessary, $a < z < b$. The intervals $[a, z]$ and $[z, b]$ miss $C$, so
$[a, b]$ misses $C$. Let $c$ be the point of $C$ in the convex component $N$ of
$M$ containing $z$. Then $c < a$ or $c > b$, and since $N$ is convex and contains
$z$ and $c$, it contains $a$ or $b$. This contradicts $M \cap (A \cup B) = \emptyset$.

*Claim 3: every $a \in A$ has an open neighbourhood contained in $U$.* Since
$a \notin \overline{B}$, there is a basic open set $O \ni a$ (an open interval, an
open ray or $X$, all convex) with $O \cap B = \emptyset$. First we show that at
most one point of $C \cap O$ lies above $a$. Suppose that $c' < c$ are two of
them. Then
$[a, c] \subseteq O$ misses $B$.

- Since $c' \in M \subseteq L$, it lies in some $C_{X \setminus A}(b')$ with
  $b' \in B$. If $b' < c'$, then $b' < a$, as $b'$ is not in $[a, c'] \subseteq O$; but then
  $a$ lies between $b'$ and $c'$, contradicting $[b', c'] \cap A = \emptyset$. So
  $b' > c'$, and since $b' \notin O \supseteq [a, c]$, in fact $b' > c$.
- Since $c$ and $c'$ are distinct points of $C$, they lie in different convex
  components of $M$, so some $w$ with $c' < w < c$ is not in $M$. But
  $[a, w] \subseteq [a, c]$ misses $B$, so $w \in K$; and
  $[w, b'] \subseteq [c', b']$ misses $A$, so $w \in L$. Hence $w \in M$, a
  contradiction.

Reversing the order, at most one point of $C \cap O$ lies below $a$, and
$a \notin C$. Removing these at most two points gives a smaller basic open set
$O' \ni a$: if $c_+ > a$ is the point above, intersect $O$ with
$\{x : x < c_+\}$, and if $c_- < a$ is the point below, with $\{x : x > c_-\}$.
Then $O'$ is convex, contains $a$ and misses $B \cup C$, so
$O' \subseteq C_{X \setminus (B \cup C)}(a) \subseteq U$.

*Conclusion.* In the same way every $b \in B$ has an open neighbourhood contained
in $V$. The union $U'$ of the open neighbourhoods given by Claim 3 for the
points of $A$, and the corresponding union $V'$ for $B$, are open sets with
$A \subseteq U' \subseteq U$ and $B \subseteq V' \subseteq V$, so they are
disjoint by Claim 2. $\blacksquare$
