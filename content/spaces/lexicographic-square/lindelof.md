---
value: true
status: lean
lean: TopologyByExample.LexicographicSquare.instLindelofSpace
---
## Proof

We prove that the square is compact; compact spaces are Lindelöf.

*Every nonempty subset $A$ has a least upper bound.* Let $x^*$ be the supremum
of the first coordinates of points of $A$. If no point of $A$ has first
coordinate $x^*$, then $(x^*, 0)$ is an upper bound, and it is the least one:
an upper bound $(y, s) < (x^*, 0)$ has $y < x^*$, but some point of $A$ has
first coordinate $> y$. If some point of $A$ has first coordinate $x^*$, let
$t^* = \sup\{t : (x^*, t) \in A\}$. Then $(x^*, t^*)$ is an upper bound: no
point of $A$ has first coordinate $> x^*$, points with first coordinate
$< x^*$ lie below it, and points in column $x^*$ have second coordinate
$\le t^*$. It is the least: any upper bound has first coordinate $\ge x^*$,
because $A$ has a point in column $x^*$, so a smaller upper bound would be
$(x^*, s)$ with $s < t^*$; but some $(x^*, t) \in A$ has $t > s$.

*Compactness.* Let $\mathcal{U}$ be an open cover, $m = (0, 0)$ the least and
$M = (1, 1)$ the greatest element, and let $S$ be the set of $c$ such that the
closed interval $[m, c]$ is covered by finitely many members of $\mathcal{U}$.
Then $m \in S$; let $s = \sup S$ and choose $U \in \mathcal{U}$ containing $s$.

- $s \in S$. If $s = m$ this is clear. Otherwise $U$ contains a basic set
  containing $s$, hence some $(a, s]$ with $a < s$. As $a < \sup S$, some
  $c \in S$ has $c > a$; then $[m, s] \subseteq [m, c] \cup (a, s]$ is covered
  by finitely many members.
- $s = M$. Otherwise $U$ contains some $[s, b)$ with $b > s$. If some $d$
  satisfies $s < d < b$, then $[m, d] \subseteq [m, s] \cup U$ is finitely
  covered, so $d \in S$ and $d > \sup S$, impossible. If nothing lies strictly
  between $s$ and $b$, then $[m, b] = [m, s] \cup \{b\}$ is finitely covered,
  so $b \in S$, again impossible.

So $[m, M] = I^2$ is covered by finitely many members of $\mathcal{U}$.
$\blacksquare$

The Lean proof shows the first step in general (a lexicographic product of
complete linear orders is a complete linear order) and takes the second from
Mathlib (a complete linear order is compact in its order topology).
