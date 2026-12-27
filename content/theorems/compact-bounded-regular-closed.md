---
name: 'Compact-boundedness of regular closed subspaces'
kind: general
concerns:
  properties: [compact-bounded]
status: lean
lean: TopologyByExample.CompactBoundedSpace.closure_open
---
## Statement

Every regular closed subspace of a [compact-bounded](../properties/compact-bounded.md)
space $X$ is compact-bounded.

## Proof

Write $F=\overline G$ with $G$ open. Write the given nonempty
open sets of $F$ as $U_n=V_n\cap F$, with $V_n$ open in $X$. Then
$V_n\cap G$ is open in $X$ and nonempty by density of $G$ in $F$.
A compact set $K$ meeting every $V_n\cap G$ has compact intersection
with the closed set $F$. This intersection is compact as a subspace
of $F$ and meets every $U_n$. $\blacksquare$
