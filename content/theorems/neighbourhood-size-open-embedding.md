---
name: Least neighbourhood size under open embeddings
kind: general
concerns:
  properties: [finitely-many-orbits]
status: lean
lean: TopologyByExample.NeighbourhoodSize.map
---
## Statement

If $f:X\to Y$ is an open embedding, the least cardinality of an
open neighbourhood of $x$ in $X$ equals that of an open
neighbourhood of $f(x)$ in $Y$.

## Proof

The image of an open neighbourhood of $x$ is open and has the
same cardinality. Conversely, any open neighbourhood of $f(x)$
pulls back to one of $x$ of at most the same cardinality, by
injectivity. $\blacksquare$
