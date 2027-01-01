---
name: Long orders admit no compatible quasi-metric
kind: general
status: lean
lean: TopologyByExample.not_quasiMetrizable_of_bddAbove_of_countable
concerns:
  properties: [linearly-orderable, quasi-metrizable]
---
## Statement

Let $X$ be a nonempty conditionally complete linear order with its order
topology. Suppose $X$ has no greatest point and every countable subset
has an upper bound. Then $X$ is not [quasi-metrizable](../properties/quasi-metrizable.md).

## Proof

First assign to each $y$ a neighbourhood $U_y$. There is a point $a$
such that $(a,y]\subseteq U_y$ for arbitrarily large $y$. Otherwise, for
each $a$ choose $b(a)$ above which this inclusion always fails. Take a
sequence with $a_{n+1}>\max\{a_n,b(a_n)\}$ and let $y=\sup_n a_n$.
For large $n$ we have $(a_n,y]\subseteq U_y$, a contradiction.

Now suppose $d$ is a compatible quasi-metric. Apply the observation at
each radius $1/(n+1)$ to the forward balls and choose $c$ above all the
resulting left endpoints. We can choose a strictly increasing sequence
$y_n>c$ with $d(y_n,c)<1/(n+1)$. Then $y_n$ converges to its supremum $y$.
The triangle inequality gives $d(y,c)=0$, although $(c,\infty)$ is a
neighbourhood of $y$ missing $c$. $\blacksquare$
