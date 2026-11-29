---
name: A densely ordered conditionally complete linear order is connected
kind: general
status: lean
lean: ordered_connected_space
concerns:
  properties: [linearly-orderable]
---
## Statement

Let $X$ carry the order topology of a linear order $<$ that is densely ordered
(between any two elements there is a third) and in which every nonempty subset
with an upper bound has a least upper bound, and every nonempty subset with a
lower bound has a greatest lower bound. Then $X$ is connected: it is not the union
of two disjoint nonempty open sets.

## Proof

Suppose that $X = U \cup V$ with $U$ and $V$ disjoint, nonempty and open. We
derive a contradiction. Choose $a \in U$ and $b \in V$; exchanging the roles of
$U$ and $V$ if necessary, we may assume that $a < b$. Let
$$S = \{c : a \le c \le b \text{ and } [a, c] \subseteq U\},$$
where $[a, c] = \{s : a \le s \le c\}$. Then $a \in S$, and $S$ is bounded above
by $b$, so it has a least upper bound $m$, with $a \le m \le b$.

Every $s$ with $a \le s < m$ lies in $U$: since $s$ is not an upper bound of $S$,
some $c \in S$ has $c > s$, and then $s \in [a, c] \subseteq U$.

*Case $m \in U$.* Then $m \ne b$, since $b \in V$, so $m < b$. The open set $U$
contains a basic open set containing $m$: an interval $(d, e)$ with
$d < m < e$, a ray $\{s : s < e\}$ with $m < e$, a ray $\{s : s > d\}$, or $X$.
Let $e' = \min(e, b)$, or $e' = b$ if the basic set has no upper bound $e$. Then
$m < e'$ and every $s$ with $m \le s < e'$ lies in $U$. Since the order is
dense, choose $c$ with $m < c < e'$. Then $[a, c]$ consists of points below $m$,
the point $m$ and points between $m$ and $e'$, all in $U$, and $c \le b$. So
$c \in S$, contradicting $c > m$.

*Case $m \in V$.* Then $m \ne a$, so $a < m$. The open set $V$ contains a basic
open set containing $m$: an interval $(d, e)$ with $d < m < e$, a ray
$\{s : s > d\}$ with $d < m$, a ray $\{s : s < e\}$, or $X$. Let
$d' = \max(d, a)$, or $d' = a$ if the basic set has no lower bound $d$. Then
$a \le d' < m$ and every $s$ with $d' < s \le m$ lies in $V$. Since the order is dense, choose $c$ with $d' < c < m$. Then $c \in V$,
and $a \le c < m$, so $c \in U$, contradicting $U \cap V = \emptyset$.

Both cases are impossible, so $X$ is connected. $\blacksquare$
