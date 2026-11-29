---
value: true
status: lean
lean: TopologyByExample.LexicographicSquare.instFirstCountableTopology
---
## Proof

Every neighbourhood of a point $p$ contains a basic open set containing $p$:
an open interval $(a, b)$ with $a < p < b$, or a ray $\{s < b\}$ with $p < b$,
or a ray $\{s > a\}$ with $a < p$. It therefore suffices to give, for each
$p$, a sequence of open sets containing $p$ such that for every $a < p$
(respectively $b > p$) all but finitely many of them lie above $a$
(respectively below $b$). Write $p = (x, t)$; in each case $n$ ranges over the
integers large enough that the points written lie in $I^2$.

- $0 < t < 1$: take $((x, t - 1/n), (x, t + 1/n))$. If $a < p$ then either $a$
  has first coordinate $< x$, or $a = (x, s)$ with $s < t$; in both cases
  $(x, t - 1/n) > a$ for large $n$. Symmetrically for $b > p$.
- $t = 0$, $x > 0$: take $((x - 1/n, 0), (x, 1/n))$. A point $a < (x, 0)$ has
  first coordinate $y < x$, and $(x - 1/n, 0) > a$ once $x - 1/n > y$. A point
  $b > (x, 0)$ is either $(x, u)$ with $u > 0$, and then $(x, 1/n) < b$ once
  $1/n < u$, or has first coordinate $> x$, and then $(x, 1/n) < b$ always.
- $t = 1$, $x < 1$: symmetrically, $((x, 1 - 1/n), (x + 1/n, 1))$.
- $p = (0, 0)$, the least element: take the rays $\{s < (0, 1/n)\}$; nothing
  lies below $p$, and $b > p$ is handled as in the case $t = 0$.
- $p = (1, 1)$, the greatest element: symmetrically, $\{s > (1, 1 - 1/n)\}$.

In each case the sets are open, contain $p$, and every basic neighbourhood of
$p$ contains one of them. $\blacksquare$

Alternatively: a linearly ordered space is first countable if and only if, for
every point $p$, the set $\{s : s < p\}$ has a countable cofinal subset and the
set $\{s : s > p\}$ has a countable coinitial subset. (Given such subsets
$\{a_n\}$ and $\{b_n\}$, the sets $(a_m, b_n)$, with the rays in place of
intervals where a set is empty, form a countable neighbourhood base at $p$;
conversely, if $\{s : s < p\}$ is nonempty, a countable neighbourhood base
$U_1, U_2, \dots$ at $p$ gives points $a_n < p$ with $(a_n, p] \subseteq U_n$,
and these are cofinal below $p$: for $a < p$ the open ray $\{s : s > a\}$
contains some $U_n$, hence $(a_n, p]$, so $a_n \ge a$.) The lexicographic square has such subsets: below $(x, t)$ the points
$(x, t - 1/n)$ if $t > 0$, and $(x - 1/n, 1)$ if $t = 0$ and $x > 0$;
symmetrically above.
