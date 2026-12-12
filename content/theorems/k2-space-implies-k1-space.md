---
name: 'Every $k_2$-space is a $k_1$-space'
kind: implication
hypotheses: [k2-space]
conclusion: k1-space
status: lean
lean: TopologyByExample.CompactTests.two_one
---
## Statement

Every $k_2$-space is a $k_1$-space.

## Proof

Suppose $A$ has closed trace on every compact subspace of $X$.
For a continuous map $f:K\to X$ from a compact Hausdorff space,
$f(K)$ is compact. Pull back its closed subset $A\cap f(K)$ along
$f:K\to f(K)$ to see that $f^{-1}(A)$ is closed. The $k_2$ property
now gives closedness of $A$. $\blacksquare$
