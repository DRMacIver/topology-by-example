---
value: true
status: lean
lean: TopologyByExample.LexicographicSquare.instFirstCountableTopology
---
## Proof

Let $p \in I^2$. Every neighbourhood of $p$ contains a basic open set
containing $p$: an open interval $(a, b)$ with $a < p < b$, a ray
$\{s : s < b\}$ with $p < b$, or a ray $\{s : s > a\}$ with $a < p$. It
therefore suffices to find a countable sequence of open sets containing $p$
such that, for every $a < p$ (respectively $b > p$), all but finitely many of
the sets lie above $a$ (respectively below $b$). Write $p = (x, t)$. In each
case below, $n$ ranges over the integers large enough for the points written to
lie in $I^2$. The map $(y, u) \mapsto (1 - y, 1 - u)$ reverses the order, so it
is a homeomorphism of the square onto itself, and the statements below
described as symmetric follow from the ones before them by applying this map.

- $0 < t < 1$: take the intervals $((x, t - 1/n), (x, t + 1/n))$. If $a < p$,
  then either $a$ has first coordinate less than $x$, or $a = (x, s)$ with
  $s < t$; in both cases $(x, t - 1/n) > a$ for large $n$. The case $b > p$ is
  symmetric.
- $t = 0$ and $x > 0$: take $((x - 1/n, 0), (x, 1/n))$. A point $a < (x, 0)$ has
  first coordinate $y < x$, and $(x - 1/n, 0) > a$ once $x - 1/n > y$. A point
  $b > (x, 0)$ is either $(x, u)$ with $u > 0$, and then $(x, 1/n) < b$ once
  $1/n < u$, or has first coordinate greater than $x$, and then
  $(x, 1/n) < b$ for every $n$.
- $t = 1$ and $x < 1$: symmetrically, take $((x, 1 - 1/n), (x + 1/n, 1))$.
- $p = (0, 0)$, the least element: take the rays $\{s : s < (0, 1/n)\}$. Nothing
  lies below $p$, and $b > p$ is handled as in the case $t = 0$.
- $p = (1, 1)$, the greatest element: symmetrically, take the rays
  $\{s : s > (1, 1 - 1/n)\}$.

In each case the sets are open and contain $p$, and every basic neighbourhood
of $p$ contains one of them. $\blacksquare$

Alternatively, a space carrying the order topology of a linear order is first
countable if, for every point $p$, the set $\{s : s < p\}$ has a countable
cofinal subset $\{a_m\}$ and the set $\{s : s > p\}$ has a countable coinitial
subset $\{b_n\}$. Indeed, the sets $(a_m, b_n)$ are then countably many open
sets containing $p$ (with the ray $\{s : s < b_n\}$ in place of the interval if
nothing lies below $p$, the ray $\{s : s > a_m\}$ if nothing lies above $p$, and
the whole space if both), and a basic open set $(a, b)$ containing $p$ contains
$(a_m, b_n)$ for any $a_m \ge a$ and $b_n \le b$, which exist by cofinality;
rays containing $p$ are handled in the same way. The lexicographic square has
such subsets, with $n$ large enough that the points lie in $I^2$. Below $(x, t)$
take the points $(x, t - 1/n)$ if $t > 0$, and $(x - 1/n, 1)$ if $t = 0$ and
$x > 0$. Above $(x, t)$ take $(x, t + 1/n)$ if $t < 1$, and $(x + 1/n, 0)$ if
$t = 1$ and $x < 1$.
