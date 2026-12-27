---
name: 'Countable pracompactness of regular closed subspaces'
kind: general
concerns:
  properties: [countably-pracompact]
status: lean
lean: TopologyByExample.CountablyPracompactSpace.closure_open
---
## Statement

Every regular closed subspace of a [countably pracompact](../properties/countably-pracompact.md)
space $X$ is countably pracompact.

## Proof

Let $D$ be dense in $X$ and suppose every sequence in $D$ has a
cluster point in $X$. Write $F=\overline G$ with $G$ open. Each
nonempty relatively open $V\cap F$, with $V$ open in $X$, meets
$G$, so $V\cap G$ is a nonempty open set and meets $D$. Thus
$D\cap F$ is dense in $F$. Each sequence in it has a cluster point
in $X$, which lies in $F$ by closedness and remains a cluster point
in the subspace. $\blacksquare$
