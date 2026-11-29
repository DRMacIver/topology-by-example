---
name: Closed intervals of a conditionally complete linear order are compact
kind: general
status: lean
lean: ConditionallyCompleteLinearOrder.toCompactIccSpace
concerns:
  properties: [compact, linearly-orderable]
---
## Statement

Let $X$ carry the order topology of a linear order $<$ in which every nonempty
subset with an upper bound has a least upper bound and every nonempty subset
with a lower bound has a greatest lower bound. Then every closed interval
$[a, b] = \{x : a \le x \le b\}$ of $X$ is compact.

## Proof

If $b < a$ the interval is empty. Let $a \le b$ and let $\mathcal{U}$ be a
family of open sets of $X$ covering $[a, b]$. Let $S$ be the set of
$c \in [a, b]$ such that $[a, c]$ is covered by finitely many members of
$\mathcal{U}$. Then $a \in S$, and $S$ is bounded above by $b$, so it has a
least upper bound $s$, with $a \le s \le b$. Choose $U \in \mathcal{U}$
containing $s$. We show that $s \in S$ and that $s = b$, which proves that
$[a, b]$ is covered by finitely many members of $\mathcal{U}$.

*Claim 1: $s \in S$.* If $s = a$ this holds. Otherwise $a < s$. The set $U$
contains a basic open set containing $s$, which is a ray $\{x : x < e\}$, a ray
$\{x : x > d\}$ or an open interval $(d, e)$, with $d < s < e$ wherever these
bounds occur. In each case $U$ contains the interval $(d, s]$ for some $d < s$:
take the bound $d$ if it occurs, and otherwise $d = a$. Since $d < s$ and $s$ is
the least upper bound of $S$, some $c \in S$ has $c > d$. Then
$[a, s] \subseteq [a, c] \cup (d, s]$, so $[a, s]$ is covered by finitely many
members of $\mathcal{U}$ together with $U$, and $s \in S$.

*Claim 2: $s = b$.* Suppose $s < b$. As in Claim 1, $U$ contains the set
$[s, e) = \{x : s \le x < e\}$ for some $e > s$: take the upper bound $e$ of the
basic open set if it occurs, and otherwise $e = b$. Let $e' = \min(e, b)$, so
that $s < e' \le b$ and $[s, e') \subseteq U$. There are two cases.

- Some $y$ satisfies $s < y < e'$. Then $[a, y] \subseteq [a, s] \cup U$ is
  covered by finitely many members of $\mathcal{U}$, by Claim 1, so $y \in S$
  and $y > s$, which is impossible.
- Nothing lies strictly between $s$ and $e'$. Then
  $[a, e'] = [a, s] \cup \{e'\}$ is covered by finitely many members of
  $\mathcal{U}$, since $e' \in [a, b]$ lies in some member of $\mathcal{U}$. So
  $e' \in S$ and $e' > s$, again impossible.

Hence $s = b \in S$. $\blacksquare$
