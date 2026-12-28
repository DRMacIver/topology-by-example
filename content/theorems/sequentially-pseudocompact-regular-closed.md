---
name: 'Sequential pseudocompactness of regular closed subspaces'
kind: general
concerns:
  properties: [sequentially-pseudocompact]
status: lean
lean: TopologyByExample.SequentiallyPseudocompactSpace.closure_open
---
## Statement

Every regular closed subspace of a [sequentially pseudocompact](../properties/sequentially-pseudocompact.md)
space $X$ is sequentially pseudocompact.

## Proof

Write $F=\overline G$ with $G$ open. Write the given nonempty
open sets of $F$ as $U_n=V_n\cap F$, with $V_n$ open in $X$. Then
$V_n\cap G$ is open in $X$ and nonempty by density of $G$ in $F$.
Find a subsequence and a point $x$ of $X$ whose every neighbourhood
meets all but finitely many terms of the subsequence of $V_n\cap G$.
Since $X\setminus F$ meets none of them, $x\in F$. A neighbourhood
of $x$ in $F$ contains the trace of an ambient neighbourhood, so meets
all but finitely many of the corresponding $U_n$. $\blacksquare$
