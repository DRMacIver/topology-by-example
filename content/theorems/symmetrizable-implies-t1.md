---
name: 'Symmetrizable spaces are $T_1$'
kind: implication
hypotheses: [symmetrizable]
conclusion: t1
status: lean
lean: TopologyByExample.Develop.t1
---
## Statement

Symmetrizable spaces are $T_1$.

## Proof

For $y\ne x$, the ball of radius $d(y,x)$ about $y$ misses $x$.
Thus the complement of $\{x\}$ passes the test for openness. $\blacksquare$
