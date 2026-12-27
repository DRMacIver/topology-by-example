---
name: 'Selective pseudocompactness of regular closed subspaces'
kind: general
concerns:
  properties: [selectively-pseudocompact]
status: lean
lean: TopologyByExample.SelectivelyPseudocompactSpace.closure_open
---
## Statement

Every regular closed subspace of a [selectively pseudocompact](../properties/selectively-pseudocompact.md)
space $X$ is selectively pseudocompact.

## Proof

Write $F=\overline G$ with $G$ open. Write the given nonempty
open sets of $F$ as $U_n=V_n\cap F$, with $V_n$ open in $X$. Then
$V_n\cap G$ is open in $X$ and nonempty by density of $G$ in $F$.
Choose $x_n\in V_n\cap G$ with a cluster point $x$ in $X$.
Closedness gives $x\in F$. Every neighbourhood of $x$ in $F$
contains the trace of an ambient neighbourhood and so contains
$x_n$ for infinitely many $n$. $\blacksquare$
