---
name: Values on the base line propagate to $\infty$
status: lean
lean: TopologyByExample.Mysior.apply_infty_mem_of_infinite
order: 1
references:
  - {source: mysior-1981, locator: "p. 652, fourth paragraph", note: "the idea of the argument, there for the zero set of a function vanishing on a closed half-line of the base line"}
---
## Statement

Let $f : X \to \mathbb{R}$ be continuous, $C \subseteq \mathbb{R}$ closed and
$m \in \mathbb{R}$. If $f(x, 0) \in C$ for infinitely many $x$ with $m < x < m + 1$,
then $f(\infty) \in C$.

## Proof

We show that the hypothesis passes from each unit interval of the base line to the
next, and then to $\infty$, since every tail contains a whole unit interval.

*Step 1: for each $x$, $f(p) = f(x, 0)$ for all but countably many $p \in W_x$.*
For $k \ge 1$ the set $V_k = \{q : |f(q) - f(x, 0)| < 1/k\}$ is open and contains
$(x, 0)$, so it contains all but finitely many points of $W_x$. The points of
$W_x$ where $f$ differs from $f(x, 0)$ lie outside some $V_k$, so they form a
countable union of finite sets.

*Step 2: if $f(x, 0) \in C$ for infinitely many $x \in (m, m + 1)$, then
$f(y, 0) \in C$ for infinitely many $y \in (m + 1, m + 2)$.* Choose distinct
$k_0, k_1, \dots$ in $(m, m + 1)$ with $f(k_j, 0) \in C$, and let $E$ be the set of
first coordinates of the points $p \in W_{k_j}$, for some $j$, with
$f(p) \ne f(k_j, 0)$. By Step 1, $E$ is countable. Let $y \in (m + 1, m + 2)$ with
$y \notin E$. For each $j$ let $t_j = y - k_j$, so $0 < t_j < 2$, and let
$q_j = (y, t_j)$. Then $q_j$ lies on the vertical segment of $W_y$ and on the
slanted segment of $W_{k_j}$, as $q_j = (k_j + t_j, t_j)$. Its first coordinate
$y$ is not in $E$, so $f(q_j) = f(k_j, 0) \in C$. The points $q_j$ are distinct
points of $W_y$, and every neighbourhood of $(y, 0)$ contains all but finitely
many of them, so $q_j \to (y, 0)$. By continuity $f(q_j) \to f(y, 0)$, and $C$ is
closed, so $f(y, 0) \in C$. This holds for all $y \in (m + 1, m + 2)$ outside the
countable set $E$, so for infinitely many $y$.

*Step 3.* By Step 2 and induction, for every $j \in \mathbb{N}$ there are
infinitely many $x \in (m + j, m + j + 1)$ with $f(x, 0) \in C$. Suppose that
$f(\infty) \notin C$. The open set $f^{-1}(\mathbb{R} \setminus C)$ contains
$\infty$, so it contains a tail $T_n$. Choose $j$ with $m + j > n$ and $x \in
(m + j, m + j + 1)$ with $f(x, 0) \in C$. Then $(x, 0) \in T_n$, so
$f(x, 0) \notin C$, a contradiction. $\blacksquare$
