---
name: 'Both transversal dichotomies fail in sufficiently large products'
kind: general
concerns:
  properties: [full-transversal-dichotomy, partial-transversal-dichotomy, indiscrete]
  operators: [product]
status: lean
lean: TopologyByExample.Alpha.Transversal.Grid.failure_pi
---
## Statement

Write $\mathfrak b$ for the [bounding number](bounding-dominating-splitting-numbers.md).
A nonempty product with at least $\mathfrak b$ factors that are
[not indiscrete](../properties/indiscrete.md) fails both the
[full transversal dichotomy](../properties/full-transversal-dichotomy.md)
and the [partial transversal dichotomy](../properties/partial-transversal-dichotomy.md).
No separation assumption is needed.

## Proof

For each dichotomy take $D=R\times\mathbb N$ with $R$ countably
infinite. Use the [product realisation of tests](transversal-grid-realization.md)
to obtain $x\in X$ and an injection $p:D\to X$.
Enumerate $R$ without repetitions. The images of the rows are disjoint,
countably infinite sets converging to $x$, since each test meets each
row only finitely. In testing
a proposed capture we can discard points outside $p[D]$. Pulling the
remaining set back along $p$ gives a set meeting every test finitely.

*Full.* Take $R=\mathbb N$ and the
[graph tests](transversal-grid-full.md). A choice meeting every test
finitely is possible from every thinning of the rows. But every set
with these finite intersections contains almost all points of only
finitely many rows.

*Partial.* Take $R=\mathbb N^2$ and the
[two families of tests on triples](transversal-grid-partial.md).
Make an arbitrary choice in each thinned row, then keep an infinite
subset of the choices meeting every test finitely. Thus every
thinning admits a convergent infinite partial transversal. Every
set meeting the tests finitely, however, has infinite intersection
with only finitely many rows. $\blacksquare$

## The local obstruction

For the full dichotomy there is also a
[version at a specified product point](transversal-groupwise-obstruction.md).
It counts coordinates where the point has a proper neighbourhood.
