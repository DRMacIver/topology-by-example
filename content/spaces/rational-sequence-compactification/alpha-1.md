---
value: false
status: lean
lean: TopologyByExample.RationalSequence.not_alpha_one_compactification
---
For each rational $q$, take the row
$$r_{q,k}=\frac{\lfloor 2^kq\rfloor+1}{2^k},\qquad k\geq 0.$$
It approaches $q$ strictly from above in the Euclidean topology, so
its range is infinite. In the compactification it converges to
$\infty$. Indeed, if $K$ is compact in the rational sequence topology,
then $K\setminus\{q\}$ is still compact because $q$ is isolated.
Its Euclidean image is closed and misses $q$, so the row eventually
avoids $K$. Thus the rows give a continuous map from the wedge of
countably many convergent sequences, with common limit sent to $\infty$.

Suppose a set $A$ converging to $\infty$ contains all but finitely
many points of each row. For each $n$ let $U_n$ be the union of the
intervals
$$\left(\frac{m}{2^k},\frac{m+1}{2^k}\right)
\quad\text{with } k\geq n,\quad m\in\mathbb Z,\quad \frac{m}{2^k}\in A.$$
Every real open interval contains a rational $q$ and hence contains
such a left endpoint $r_{q,k}$ for arbitrarily large $k$. Thus $U_n$
is open and dense. By the Baire category theorem there is an irrational
$x$ in every $U_n$.

Infinitely many of the [dyadic approximations](../rational-sequence-topology/index.md)
of $x$ therefore belong to $A$. They take infinitely many distinct
values since they converge to $x$ in the Euclidean topology and are
all rational. But these approximations together with $x$ form a compact
set in the rational sequence topology, contradicting convergence of
$A$ to $\infty$. $\blacksquare$
