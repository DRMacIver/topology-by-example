---
name: Perfectly normal spaces are completely normal
kind: implication
hypotheses: [perfectly-normal]
conclusion: completely-normal
status: lean
lean: instance
cross_ids:
  pi-base: [T000156]
  mathlib: PerfectlyNormalSpace.toCompletelyNormalSpace
---
## Statement

Every [perfectly normal](../properties/perfectly-normal.md) space is
[completely normal](../properties/completely-normal.md).

## Proof

Let $X$ be perfectly normal and let $A$ and $B$ be separated:
$\overline{A} \cap B = \emptyset = A \cap \overline{B}$.

*Countable closed covers.* The closed set $\overline{B}$ is a $G_\delta$ set,
$\overline{B} = \bigcap_n W_n$ with each $W_n$ open, so the open set
$X \setminus \overline{B}$ is the union of the closed sets
$F_n = X \setminus W_n$. It contains $A$. Likewise
$X \setminus \overline{A} = \bigcup_n G_n$ with each $G_n$ closed, and it
contains $B$.

*Shrinking.* Each $F_n$ is a closed set inside the open set
$X \setminus \overline{B}$, so by [normality](../properties/normal.md) there is
an open $U_n$ with $F_n \subseteq U_n$ and $\overline{U_n} \cap \overline{B} = \emptyset$.
Likewise there is an open $V_n \supseteq G_n$ with
$\overline{V_n} \cap \overline{A} = \emptyset$. Put
$$U = \bigcup_n \Bigl(U_n \setminus \bigcup_{k \le n} \overline{V_k}\Bigr), \qquad V = \bigcup_n \Bigl(V_n \setminus \bigcup_{k \le n} \overline{U_k}\Bigr).$$
Both are open, as unions of open sets minus finitely many closed sets.

*$A \subseteq U$ and $B \subseteq V$.* A point $a \in A$ lies in some $F_n
\subseteq U_n$, and in no $\overline{V_k}$, since these miss $\overline{A}$. So
$a \in U$. In the same way $B \subseteq V$.

*$U \cap V = \emptyset$.* Suppose that $z$ lies in the $n$-th set of the union
defining $U$ and in the $m$-th set of the union defining $V$. If $n \le m$, then
$z \in U_n$ but $z \notin \overline{U_n}$, a contradiction; if $m \le n$, then
$z \in V_m$ but $z \notin \overline{V_m}$, again a contradiction.
$\blacksquare$
