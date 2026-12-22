---
name: Sequential compactness of Cantor cubes and the splitting number
kind: general
status: lean
lean: TopologyByExample.seqCompactSpace_cantorCube_iff
concerns:
  properties: [sequentially-compact]
---
## Statement

For every set $I$, the Cantor cube $2^I$ is [sequentially compact](../properties/sequentially-compact.md) if and only if $|I|<\mathfrak s$, where $\mathfrak s$ is the [splitting number](../axioms/splitting-number-aleph-one.md).

## Proof

Regard a sequence in $2^I$ as a table of zeros and ones, with rows indexed by $\mathbb N$ and columns by $I$. For each $i\in I$ let $A_i$ be the set of rows with a one in column $i$. The subsequence on an infinite set $B$ of rows converges exactly when each column is eventually constant on $B$. Equivalently, no $A_i$ splits $B$ into two infinite pieces.

If $|I|<\mathfrak s$, such a $B$ exists for every table. If $|I|\ge\mathfrak s$, use the characteristic functions of a splitting family as columns, filling any spare columns with zeros. Every infinite set of rows now has a column that takes both values infinitely often. $\blacksquare$
