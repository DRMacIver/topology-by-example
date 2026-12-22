---
name: 'The zero section is a closed embedding'
kind: general
concerns:
  operators: [attached-lines]
status: lean
lean: TopologyByExample.AttachedLines.closedEmbedding
---
## Statement

In the space with [attached lines](../operators/attached-lines.md) $L(X)$,
the map $i\colon X\to L(X)$ sending $x$ to $(x,0)$ is a closed embedding.

## Proof

The map $i$ is continuous by definition. Its left inverse $r(x,t)=x$
is continuous, since it is the identity on the zero section and constant
on each line. The height map $(x,t)\mapsto t$ is also continuous by
the same tests. The image of $i$ is its closed zero set. $\blacksquare$
