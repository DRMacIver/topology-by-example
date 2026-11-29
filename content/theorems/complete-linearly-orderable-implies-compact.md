---
name: Completely linearly orderable spaces are compact
kind: implication
hypotheses: [complete-linearly-orderable]
conclusion: compact
axioms: []
status: lean
lean: TopologyByExample.compactSpace_of_exists_completeLinearOrder
---
## Statement

Every space whose topology is the order topology of a complete linear order is
compact.

## Proof

Let $X$ carry the order topology of a complete linear order $<$, and let
$\mathcal{U}$ be an open cover of $X$. As $X$ is nonempty (a complete linear
order has a least upper bound of the empty set), it has a least element $m$
and a greatest element $M$. For $c \in X$ write $[m, c] = \{x : x \le c\}$.
Let $S$ be the set of $c \in X$ such that $[m, c]$ is covered by finitely many
members of $\mathcal{U}$. Then $m \in S$. Let $s$ be the least upper bound of
$S$, and choose $U \in \mathcal{U}$ containing $s$.

First, $s \in S$. If $s = m$ this holds. Otherwise $U$ contains a basic open
set containing $s$, and since $s$ is not the least element that set contains
an interval $(a, s]$ with $a < s$ (a basic set containing $s$ is a ray
$\{x : x < b\}$, a ray $\{x : x > a\}$ or an interval $(a, b)$, with $a < s < b$
where these bounds occur; if no lower bound occurs, take any $a < s$). As
$a < s$ and $s$ is the least upper bound of $S$, some $c \in S$ has $c > a$.
Then $[m, s] \subseteq [m, c] \cup (a, s]$ is covered by finitely many members
of $\mathcal{U}$ together with $U$.

Second, $s = M$. Otherwise, in the same way, $U$ contains a set
$[s, b) = \{x : s \le x < b\}$ with $b > s$. If some $d$ satisfies
$s < d < b$, then $[m, d] \subseteq [m, s] \cup U$ is covered by finitely many
members, so $d \in S$ and $d > s$, which is impossible. If nothing lies
strictly between $s$ and $b$, then $[m, b] = [m, s] \cup \{b\}$ is covered by
finitely many members, so $b \in S$ and $b > s$, again impossible.

So $X = [m, M]$ is covered by finitely many members of $\mathcal{U}$.
$\blacksquare$

Conversely, if a nonempty space is compact in the order topology of a linear
order, that order is complete.
