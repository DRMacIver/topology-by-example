---
name: 'Closed subspaces of D-spaces are D-spaces'
kind: general
concerns:
  properties: [van-douwen-d-space]
status: lean
lean: TopologyByExample.VanDouwenDSpace.of_closedEmbedding
---
## Statement

Every closed subspace of a
[D-space in the sense of van Douwen](../properties/van-douwen-d-space.md)
is a D-space.

## Proof

Let $A$ be closed in $X$ and let $N$ be a neighbourhood assignment on
$A$. For each $a\in A$, choose an open subset $V_a$ of $X$ with
$V_a\cap A=N(a)$. Put $V_x=X\setminus A$ for $x\notin A$.
Choose a closed discrete set $D$ in $X$ with the $V_x$ for $x\in D$
covering $X$. Only members indexed by $D\cap A$ can meet $A$.
Hence $D\cap A$ is closed discrete in $A$ and its assigned
neighbourhoods cover $A$. $\blacksquare$
