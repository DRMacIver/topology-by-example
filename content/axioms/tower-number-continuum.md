---
name: 'The tower number equals the continuum'
abbreviation: '$\mathfrak t=\mathfrak c$'
negation: '$\mathfrak t<\mathfrak c$'
consistency: 'The equality and its negation are each consistent relative to the consistency of ZFC.'
lean: 'TopologyByExample.towerNumber = Cardinal.continuum'
references:
  - source: handbook-set-theoretic-topology
    locator: 'ch. 3 (van Douwen), Theorem 5.1, p. 127'
    note: 'consistency: taking $\kappa=\lambda=\aleph_1$ gives the equality'
  - source: handbook-set-theoretic-topology
    locator: 'ch. 3 (van Douwen), Theorem 5.1, p. 127'
    note: 'consistency of the negation: taking $\kappa=\aleph_1$ and $\lambda=\aleph_2$ gives strict inequality'
---
## Statement

The axiom **$\mathfrak{t} = \mathfrak{c}$** states that the
[tower number](tower-number-aleph-one.md) equals the continuum:
$\mathfrak{t} = \mathfrak{c}$, where $\mathfrak{c} = 2^{\aleph_0}$.

Since [the tower number is at most the continuum](../theorems/tower-number-at-most-continuum.md),
the negation of this equality is $\mathfrak{t} < \mathfrak{c}$. The equality
follows from the [continuum hypothesis](ch.md), since
[CH implies $\mathfrak{t} = \mathfrak{c}$](../theorems/ch-implies-tower-number-continuum.md).
