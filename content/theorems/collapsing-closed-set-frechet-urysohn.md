---
name: Collapsing a closed set is a closed map
kind: general
status: lean
lean: TopologyByExample.isClosedMap_collapseOneMap
concerns:
  properties: [frechet-urysohn]
---
## Statement

Let $A$ be a closed subset of a space $X$, and let $q:X\to Y$ collapse $A$ to a single point, where $Y$ has the quotient topology. Then $q$ is a closed map.

## Proof

Let $F\subseteq X$ be closed. If $F\cap A=\emptyset$, then $q^{-1}(q(F))=F$. Otherwise $q^{-1}(q(F))=F\cup A$. In both cases this set is closed in $X$, so $q(F)$ is closed in the quotient topology. $\blacksquare$
