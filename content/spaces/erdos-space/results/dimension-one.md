---
name: Small inductive dimension one
status: lean
lean: TopologyByExample.ErdosSpace.smallInductiveDimension_eq_one
references:
- source: erdos-1940
  locator: pp. 734–736
---
## Statement

Erdős space has small inductive dimension exactly one. A space has *small inductive dimension at most one* if it has a base of open sets whose frontiers are zero-dimensional, and *small inductive dimension exactly one* if in addition it is not zero-dimensional.

## Proof

Every open metric ball $B(c, r)$ has frontier contained in the metric sphere $\{x \in E : d(x, c) = r\}$, which is [zero-dimensional](spheres.md). Zero-dimensionality passes to subspaces, and open metric balls form a base for $E$, so $E$ has small inductive dimension at most one. Since Erdős space is [not zero-dimensional](../zero-dimensional.md), its small inductive dimension is exactly one. $\blacksquare$
