---
name: 'A diagonal subsequence for $\alpha_4$'
kind: general
concerns:
  properties: [alpha-4]
status: lean
lean: TopologyByExample.Alpha.sequence_diagonal
---
## Statement

In a space with [$\alpha_4$](../properties/alpha-4.md), let
$x_{nm}\to x$ as $m\to\infty$ for every $n$. There are strictly increasing
indices $n_k$ and indices $m_k$ with $x_{n_k m_k}\to x$. The sequences
may have repetitions.

## Proof

If infinitely many rows have finite range, use those rows. The limit
belongs to the closure of each finite range, hence to the closure of
some singleton in it. Choosing such a point in each of these rows gives
a sequence lying entirely in every neighbourhood of $x$.

Otherwise pass to rows with infinite range. Their ranges converge to
$x$ as sets. Thin them to pairwise disjoint infinite subsets by asking
for a fresh point from each row infinitely often. Apply $\alpha_4$ to
these subsets and take one point of the resulting convergent set from
each thinned row it meets, in increasing order of row index. The chosen points
are distinct, so the sequence converges to $x$. $\blacksquare$
