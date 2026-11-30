---
name: When the space is first countable
status: lean
lean: Topology.IsUpper.firstCountableTopology_iff
order: 10
---
## Statement

Let $X$ be a linearly ordered set with its right order topology. Then $X$ is first countable if
and only if, for every $x \in X$, the set $\{y : y < x\}$ has a countable cofinal subset: a
countable set $C_x$ of points below $x$ such that every $y < x$ has some $c \in C_x$ with
$y \le c$.

## Proof

We use that every neighbourhood $N$ of a point $x$ either is $X$ or contains an open ray
$(a, \to)$ with $a < x$: it contains an open set containing $x$, which is a union of sets $X$ and
open rays (an intersection of finitely many rays being a ray).

*If each $\{y : y < x\}$ has a countable cofinal subset $C_x$.* The rays $(c, \to)$, $c \in C_x$,
are open and contain $x$. If $N$ is a neighbourhood of $x$ and $N \ne X$, then $N \supseteq (a, \to)$
for some $a < x$; choosing $c \in C_x$ with $a \le c$ gives $(c, \to) \subseteq N$. If $N = X$,
any of these rays lies in $N$, and if $C_x$ is empty then $x$ is the least element and its only
neighbourhood is $X$. So the rays $(c, \to)$, $c \in C_x$, together with $X$, form a countable
neighbourhood base at $x$.

*If $X$ is first countable.* Let $x \in X$ and let $N_0, N_1, \dots$ be a neighbourhood base at
$x$. For each $n$ such that $N_n$ contains a ray $(a, \to)$ with $a < x$, choose such an $a = a_n$,
and let $C_x$ be the set of these $a_n$, a countable set of points below $x$. Given $y < x$, the
ray $(y, \to)$ is a neighbourhood of $x$, so it contains some $N_n$. This $N_n$ is not $X$, since
$y \notin (y, \to)$, so $a_n$ is defined and $(a_n, \to) \subseteq N_n \subseteq (y, \to)$. If
$a_n < y$, then $y \in (a_n, \to)$ but $y \notin (y, \to)$, a contradiction; so $y \le a_n$, and
$C_x$ is cofinal in $\{y : y < x\}$. $\blacksquare$
