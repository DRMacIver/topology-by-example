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

The [tower number](tower-number-aleph-one.md) equals the continuum: $\mathfrak t=\mathfrak c$.

Since [the tower number is at most continuum](../theorems/tower-number-at-most-continuum.md), the negation of this equality is $\mathfrak t<\mathfrak c$.

## Consistency

The equality follows from CH, because $\aleph_1\leq\mathfrak t\leq\mathfrak c$. More generally, there are models with prescribed regular cardinals $\aleph_1\leq\kappa\leq\lambda$ with $\mathfrak t=\kappa$ and $\mathfrak c=\lambda$. Taking $\kappa=\lambda=\aleph_1$ gives the equality; taking $\kappa=\aleph_1$ and $\lambda=\aleph_2$ gives its negation. Both conclusions are relative to the consistency of ZFC.
