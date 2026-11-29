---
name: A σ-compact product of nonempty spaces has only finitely many non-compact factors
kind: general
status: lean
lean: TopologyByExample.finite_setOf_not_compactSpace_of_sigmaCompactSpace_pi
concerns:
  properties: [sigma-compact, compact]
  operators: [countable-power]
---
## Statement

Let $(X_i)_{i \in I}$ be a family of nonempty spaces. If the product
$\prod_{i \in I} X_i$ is [σ-compact](../properties/sigma-compact.md), then $X_i$
is compact for all but finitely many $i \in I$.

## Proof

Write $P = \prod_{i \in I} X_i$ and $\pi_i$ for the projections. Let $J$ be the set
of $i \in I$ for which $X_i$ is not compact, and suppose, for a contradiction, that
$J$ is infinite. Choose distinct indices $i_0, i_1, \dots$ in $J$. Since $P$ is
σ-compact and nonempty, there are compact sets $K_0, K_1, \dots$ with union $P$
(a countable family of compact sets, listed with repetitions if it is finite).

For each $n$, the set $\pi_{i_n}(K_n)$ is compact, as the image of a compact set
under a continuous map ([continuous images of compact spaces are compact](continuous-image-compact.md)).
It is therefore not all of $X_{i_n}$, which is not compact, so we may choose
$y_n \in X_{i_n} \setminus \pi_{i_n}(K_n)$. Since every factor is nonempty,
there is a point $z \in P$ with $z_{i_n} = y_n$ for every $n$ (the indices $i_n$
are distinct), the other coordinates being arbitrary. Then $z \notin K_n$ for
every $n$, since $\pi_{i_n}(z) = y_n \notin \pi_{i_n}(K_n)$. This contradicts
$\bigcup_n K_n = P$. So $J$ is finite. $\blacksquare$
