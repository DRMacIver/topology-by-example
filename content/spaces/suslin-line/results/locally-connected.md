---
name: Local connectedness
status: lean
lean: TopologyByExample.SuslinLine.locallyConnectedSpace
axioms:
- binary-souslin-tree
---
## Statement

The space $S$ is locally connected.

## Proof

Because $S$ has no least or greatest element, the open intervals $(u, v)$ with $u < v$ form a base for the order topology on $S$. Each nonempty open interval $(u, v)$ is conditionally complete and densely ordered, hence connected by the same supremum argument as for the [connectedness of $S$](../connected.md). Thus $S$ has a base of connected open sets and is locally connected. $\blacksquare$
