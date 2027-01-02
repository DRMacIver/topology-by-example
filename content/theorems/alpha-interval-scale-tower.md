---
name: 'At $\mathfrak b=\aleph_1$ every $\aleph_1$-generalised tower is a cofinite scale'
kind: general
axioms: [bounding-number-aleph-one]
status: lean
lean: TopologyByExample.Alpha.GeneralizedTower.cofiniteScale
references:
  - source: szewczak-wludecka-towers
    locator: 'Lemma 6.3'
    note: 'The implication from a $\mathfrak b$-generalised tower to a cofinite scale.'
  - source: szewczak-tsaban-menger
    locator: 'Definition 4.1'
    note: 'Scales for the cofinite filter.'
---
## Statement

Let $X$ be an [$\aleph_1$-generalised tower](alpha-interval-lower.md).
If [$\mathfrak b=\aleph_1$](../axioms/bounding-number-aleph-one.md),
then $X$ is a [cofinite scale](alpha-interval-positive.md).

## Proof

The functions in $X$ are strictly increasing, and
$|X|\ge\aleph_1=\mathfrak b$. Index them by themselves.
For every strictly increasing $z:\mathbb N\to\mathbb N$ the
[lower bound from omitted intervals](alpha-interval-lower.md)
gives a strictly increasing $t$ exceeding $z$ infinitely often
with $t\le^*x$ except for countably many $x\in X$.
The exceptional family has size less than $\mathfrak b$, as
required. $\blacksquare$

At this value of $\mathfrak b$ the scale supplies
[intervals meeting the sets of strict exceedances](alpha-interval-partitions.md).
