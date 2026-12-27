---
name: 'Selective sequential pseudocompactness of regular closed subspaces'
kind: general
concerns:
  properties: [selectively-sequentially-pseudocompact]
status: lean
lean: TopologyByExample.SelectivelySequentiallyPseudocompactSpace.closure_open
---
## Statement

Every regular closed subspace of a [selectively sequentially pseudocompact](../properties/selectively-sequentially-pseudocompact.md)
space $X$ is selectively sequentially pseudocompact.

## Proof

Write $F=\overline G$ with $G$ open. Write the given nonempty
open sets of $F$ as $U_n=V_n\cap F$, with $V_n$ open in $X$. Then
$V_n\cap G$ is open in $X$ and nonempty by density of $G$ in $F$.
Choose $x_n\in V_n\cap G$ admitting a subsequence converging in $X$.
Since $F$ is closed, the limit belongs to $F$, so the subsequence
converges in $F$ as well. $\blacksquare$
