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
$\mathcal{U}$ be an open cover of $X$. A complete linear order has a least
upper bound of the empty set, so $X$ is nonempty and has a least element $m$;
it also has a greatest element $M$. For $c \in X$ write
$[m, c] = \{x : x \le c\}$. Let $S$ be the set of $c \in X$ such that $[m, c]$
is covered by finitely many members of $\mathcal{U}$. Then $m \in S$. Let $s$
be the least upper bound of $S$, and choose $U \in \mathcal{U}$ containing $s$.
We show that $s \in S$ and that $s = M$, which proves that $X = [m, M]$ is
covered by finitely many members of $\mathcal{U}$.

*Claim 1: $s \in S$.* If $s = m$ this holds. Otherwise $U$ contains a basic
open set containing $s$, which is a ray $\{x : x < b\}$, a ray $\{x : x > a\}$
or an open interval $(a, b)$, with $a < s < b$ wherever these bounds occur. In
each case $U$ contains an interval $(a, s]$ with $a < s$: take the bound $a$ if
it occurs, and otherwise any $a < s$, which exists because $s$ is not the least
element. Since $a < s$ and $s$ is the least upper bound of $S$, some $c \in S$
has $c > a$. Then $[m, s] \subseteq [m, c] \cup (a, s]$, so $[m, s]$ is covered
by finitely many members of $\mathcal{U}$ together with $U$.

*Claim 2: $s = M$.* Suppose $s < M$. As in Claim 1, $U$ contains a set
$[s, b) = \{x : s \le x < b\}$ with $b > s$: take the upper bound $b$ of the
basic open set if it occurs, and otherwise any $b > s$, which exists because
$s < M$. There are two cases.

- Some $d$ satisfies $s < d < b$. Then $[m, d] \subseteq [m, s] \cup U$ is
  covered by finitely many members of $\mathcal{U}$ by Claim 1, so $d \in S$
  and $d > s$, which is impossible.
- Nothing lies strictly between $s$ and $b$. Then $[m, b] = [m, s] \cup \{b\}$
  is covered by finitely many members of $\mathcal{U}$, since $b$ lies in some
  member of $\mathcal{U}$, so $b \in S$ and $b > s$, again impossible.

Hence $s = M \in S$, and $X$ is covered by finitely many members of
$\mathcal{U}$. $\blacksquare$

Conversely,
[a nonempty compact space carrying the order topology of a linear order is completely linearly orderable](compact-linearly-orderable-implies-complete-linearly-orderable.md).
