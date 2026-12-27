---
name: 'Two-coordinate tests from binary sequences'
order: 22
when: [coinitial]
status: lean
lean: TopologyByExample.RayPowers.pair_threshold
---
## Statement

Suppose $A$ has a countable coinitial subset. Let $J$ be an
uncountable set admitting an injection into $\{0,1\}^{\mathbb N}$.
There are thresholds $t_{ij}\in A$ for $i,j\in J$ such that each
$x\in A^J$ satisfies
$$
x_i\ge t_{ij}\quad\text{and}\quad x_j\ge t_{ij}
$$
for some distinct $i,j$.

## Proof

Choose $a_n\in A$ so that for every $b\in A$ one has $a_n\le b$
for all sufficiently large $n$. For example, list a countable
coinitial subset with repetitions and take successive minima.

Give the members of $J$ distinct infinite binary sequences. For
$i\ne j$ let $d(i,j)$ be a position at which the two sequences
differ, indexing from zero. Put $t_{ij}=a_{d(i,j)}$, and use any
values on the diagonal.

Given $x$, for each $i$ choose $n_i$ so $a_m\le x_i$ for all
$m\ge n_i$. There are only countably many finite binary words.
Two distinct indices $i,j$ therefore have the same word of length
$n_i=n_j$ as their initial segment. Then $d(i,j)\ge n_i$, as desired. $\blacksquare$
