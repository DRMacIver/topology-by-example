---
name: When the space is countably compact
status: lean
lean: Topology.IsUpper.countablyCompactSpace_iff
order: 8
---
## Statement

Let $X$ be a linearly ordered set with its right order topology. Then $X$ is countably compact if
and only if $X$ is empty, or $X$ has a least element, or no countable subset $C \subseteq X$ is
*coinitial* (every $x \in X$ has some $c \in C$ with $c \le x$).

## Proof

*If $X$ is empty or has a least element.* Then $X$ is compact, by the
[characterisation of compactness](compact-iff.md), and so countably compact.

*If no countable subset is coinitial.* Let $U_0, U_1, \dots$ be open sets covering $X$. We show
that one of them is $X$. Otherwise choose $l_n \notin U_n$ for each $n$. The countable set
$\{l_n\}$ is not coinitial, so some $x \in X$ has $x < l_n$ for every $n$. Then $x \in U_k$ for
some $k$, and since [every open set is an upper set](open-sets-chain.md), $l_k \in U_k$, a
contradiction. So every countable open cover has a subcover with one member.

*If $X$ is countably compact.* Suppose that $X$ is nonempty, has no least element, and has a
countable coinitial subset $C$. The open rays $(c, \to)$, $c \in C$, cover $X$: given $x$, there
is $z < x$ and then $c \in C$ with $c \le z < x$. Finitely many of them, $(c_1, \to), \dots,
(c_n, \to)$, with $n \ge 1$ since $X$ is nonempty, would miss the least of $c_1, \dots, c_n$. So this
countable cover has no finite subcover, a contradiction. $\blacksquare$
