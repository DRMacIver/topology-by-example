---
name: 'Partial transversals for the tests of a fast dominating scale'
kind: general
concerns:
  properties: [partial-transversal-dichotomy]
status: lean
lean: TopologyByExample.Alpha.Transversal.Band.partial_of_fast
---
## Statement

Fix a [fast dominating scale](transversal-fast-scale.md)
$(f_i)_{i<\mathfrak b}$. Let $(S_r)_{r\in\mathbb N}$ be a sequence
of infinite [good sets](transversal-band-topology.md) in $\mathbb N^3$,
allowing overlaps. Thus for each $r$ and $i$ and all sufficiently
large $n$, every $(n,k,m)\in S_r$ with $k\le f_i(n)$ satisfies
$m\le f_i(n+1)$.

Suppose that for every choice of infinite $T_r\subseteq S_r$ there
is a good set meeting $T_r$ for infinitely many $r$. Then some good
set meets $S_r$ in an infinite set for infinitely many $r$.

## Proof

We distinguish rows using infinitely many pairs $(n,k)$ from those
concentrated on finitely many pairs.

*Infinitely many pairs.* For each $r$ choose one point of $S_r$
above each pair $(n,k)$ occurring there. The chosen subsets are
good and their sections in $m$ have at most one point. By the
[finite section lemma](transversal-band-finite.md) one good set
contains all but finitely many chosen points from each row. This
suffices if infinitely many rows use infinitely many pairs.

*Finitely many pairs.* We may now assume that all but finitely
many rows use only finitely many pairs. In each such row choose
a pair $(n_r,k_r)$ above which the row has infinitely many points.
If the same $n$ occurs as $n_r$ infinitely often, the whole slice
with first coordinate $n$ gives the conclusion. It is good since
every test has at most one exceptional first coordinate there.

*Excluding finite repetition.* Otherwise, for each $n$ the chosen
$k_r$ with $n_r=n$ have a finite bound $b(n)$. Choose $f_i$ eventually
dominating $b$. In each row with a chosen pair retain just the points
$(n_r,k_r,m)$ with $m>f_i(n_r+1)$. Keep the finitely many rows
without a chosen pair unchanged.

All retained rows are infinite. A set meeting infinitely many of them
meets rows with infinitely many distinct $n_r$. For all sufficiently
large such $n_r$ we have $k_r\le b(n_r)\le f_i(n_r)$, and every
retained point there has $m>f_i(n_r+1)$. The set therefore fails
the test at $i$, contradicting the hypothesis on thinnings.
$\blacksquare$

In particular the [space defined by the scale](transversal-band-topology.md)
satisfies the [partial transversal dichotomy](../properties/partial-transversal-dichotomy.md).
For disjoint rows converging to the origin, suppose that every
thinning admits an infinite partial transversal converging there.
Each such transversal is a good set meeting infinitely many thinned
rows. The theorem gives the required infinite intersections since
good sets converge to the origin. All other points are isolated,
so there are no infinite converging rows to test there.
