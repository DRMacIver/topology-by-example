---
name: A well order in which countable sets are bounded is not perfectly normal
kind: general
status: lean
lean: TopologyByExample.not_perfectlyNormalSpace_of_bddAbove_of_countable
concerns:
  properties: [perfectly-normal]
---
## Statement

Let $X$ be a nonempty well-ordered set with no greatest element, with its order
topology, in which every countable subset has an upper bound. Then $X$ is not
[perfectly normal](../properties/perfectly-normal.md).

## Proof

Let $L$ be the set of non-isolated points of $X$. Its complement, the set of
isolated points, is a union of open one-point sets, so $L$ is closed. We show
that $L$ is not the intersection of countably many open sets.

*Claim: every open set $U \supseteq L$ contains a tail $\{x : x \ge c\}$.*
Suppose not. Then for every $c \in X$ there is a point $g(c) \ge c$ not in $U$.
Since every element has a successor (the least element above it, which exists
as $X$ is well ordered with no greatest element), we may define $x_0 = g(m)$,
for the least element $m$ of $X$, and $x_{n+1} = g(x_n^+)$. Then
$x_0 < x_1 < \dots$ and no $x_n$ lies in $U$. The countable set $\{x_n\}$ is
bounded above, so, $X$ being well ordered, it has a least upper bound $s$, the
least element of its set of upper bounds. Then $s > x_n$ for every $n$. Every open
set containing $s$ contains a set $\{z : t < z \le s\}$ with $t < s$, since
$s > x_0$ is not the least element; such a set contains some $x_n$, as $t$ is
not an upper bound, and $x_n \ne s$. So $s$ is not isolated, and $s \in L
\subseteq U$. As $U$ is open, it contains a set $\{z : t < z \le s\}$ with
$t < s$, and so it contains some $x_n$, a contradiction.

Now suppose that $L = \bigcap_n U_n$ with each $U_n$ open. By the claim each
$U_n$ contains a tail $\{x : x \ge c_n\}$. Let $c$ be an upper bound of the
countable set $\{c_n\}$. Then every $x \ge c$ lies in every $U_n$, hence in $L$.
But the successor $c^+$ of $c$ is isolated, by the theorem that
[in a linear order without a greatest element, successors are isolated](successor-isolated.md),
so $c^+ \notin L$. This contradiction shows that the closed set $L$ is not a
$G_\delta$ set, so $X$ is not perfectly normal. $\blacksquare$
