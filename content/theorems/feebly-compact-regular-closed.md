---
name: 'Feeble compactness of regular closed subspaces'
kind: general
concerns:
  properties: [feebly-compact]
status: lean
lean: TopologyByExample.FeeblyCompactSpace.closure_open
---
## Statement

Every regular closed subspace of a [feebly compact](../properties/feebly-compact.md)
space $X$ is feebly compact.

## Proof

Write $F=\overline G$ with $G$ open. Write the given nonempty
open sets of $F$ as $U_n=V_n\cap F$, with $V_n$ open in $X$. Then
$V_n\cap G$ is open in $X$ and nonempty by density of $G$ in $F$.
Find $x$ in $X$ whose every neighbourhood meets $V_n\cap G$ for
infinitely many indices. The open set $X\setminus F$ meets none of
these sets, so $x\in F$. Each neighbourhood of $x$ in $F$ contains
the trace of an ambient neighbourhood, hence meets infinitely many
terms of the original sequence. $\blacksquare$
