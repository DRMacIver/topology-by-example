---
name: 'Weak compact-boundedness of regular closed subspaces'
kind: general
concerns:
  properties: [weakly-compact-bounded]
status: lean
lean: TopologyByExample.WeaklyCompactBoundedSpace.closure_open
---
## Statement

Every regular closed subspace of a [weakly compact-bounded](../properties/weakly-compact-bounded.md)
space $X$ is weakly compact-bounded.

## Proof

Write $F=\overline G$ with $G$ open. Write the given nonempty
open sets of $F$ as $U_n=V_n\cap F$, with $V_n$ open in $X$. Then
$V_n\cap G$ is open in $X$ and nonempty by density of $G$ in $F$.
Choose a compact set $K$ meeting $V_n\cap G$ for infinitely many
indices. Its intersection with the closed set $F$ is compact, also
as a subspace of $F$, and meets $U_n$ at those same indices. $\blacksquare$
