---
name: Spaces admitting a topological group structure are bihomogeneous
kind: implication
hypotheses:
- admits-topological-group-structure
conclusion: bihomogeneous
status: lean
lean: TopologyByExample.PolishSpaces.admitsTopologicalGroupStructure_bihomogeneous
---
## Statement

Every space that [admits a topological group structure](../properties/admits-topological-group-structure.md) is [bihomogeneous](../properties/bihomogeneous.md).

## Proof

For any $x, y \in X$, the map $a \mapsto y a^{-1} x$ is a homeomorphism (with continuous inverse $b \mapsto x b^{-1} y$) that sends $x$ to $y$ and $y$ to $x$. $\blacksquare$
