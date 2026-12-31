---
name: Products of uncountable weak P-spaces obstruct 2-Markov Menger strategies
kind: general
concerns: {properties: [countable-sets-closed, 2-markov-menger]}
status: lean
lean: TopologyByExample.CoverGames.not_two_of_product
---
## Statement

Suppose $Z$ maps continuously onto $X\times Y$, where $X,Y$ are
uncountable spaces in which [countable sets are closed](../properties/countable-sets-closed.md).
Then $Z$ is not [2-Markov Menger](../properties/2-markov-menger.md).
In particular this holds for the product itself.

## Proof

Choose $z_{ij}$ in the fibre over $(i,j)$ for $i\in X$ and $j\in Y$.
Apply the [grid obstruction](locally-finite-grid-obstructs-2-markov-menger.md).
Given infinitely many rows, choose a countably infinite set $A$ of
their first coordinates. At any point of $Z$ with first coordinate $i$,
the preimage under that coordinate map of the complement of
$A\setminus\{i\}$ is an open neighbourhood meeting at most one
selected row. Use the second coordinate in the same way to thin
any infinite set of points on a fixed row. $\blacksquare$

The [square of the fortissimo space](../spaces/fortissimo-square/2-markov-menger.md)
of cardinality $\aleph_1$ is an example.
