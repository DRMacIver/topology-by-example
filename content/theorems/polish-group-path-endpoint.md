---
name: Open endpoint evaluation in path connected Polish groups
kind: general
status: lean
lean: TopologyByExample.PolishGroup.isOpenMap_endpoint
concerns:
  properties: [polish, admits-topological-group-structure, path-connected]
  spaces: [unit-interval]
---
## Statement

Let $G$ be a [path connected](../properties/path-connected.md)
[Polish](../properties/polish.md) topological group. On the
[based path group](polish-based-path-group.md) $P(G)$ with the
compact-open topology, the map $\gamma\mapsto\gamma(1)$ is open.

## Proof

Evaluation at $1$ is continuous and respects pointwise multiplication.
Every point of $G$ can be joined to the identity by a path, so evaluation
is surjective. The [based path group is Polish](polish-based-path-group.md)
and $G$ is [Baire](completely-metrizable-implies-baire.md). The
[open mapping theorem](polish-group-open-mapping.md) applies. $\blacksquare$
