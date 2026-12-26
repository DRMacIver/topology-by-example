---
name: The allowed supports form a closed set
status: lean
lean: TopologyByExample.TodorcevicPairs.Tower.closed
---
## Statement

The space $X$ is closed in $\{0,1\}^{\mathfrak t}$.

## Proof

Suppose that $S$ violates the condition for $n,k$. Keep $n+2$ indices
in $S$ witnessing distinct traces on $[0,k)$, and for each $m\in[n,k]$
keep an index $i\in S$ with $m\notin T_i$. All supports containing these
finitely many indices still violate the condition. They form an open
neighbourhood of $S$ in the cube. $\blacksquare$
