---
name: Small inductive dimension one
status: lean
lean: TopologyByExample.ErdosSpace.smallInductiveDimension_eq_one
references:
- source: erdos-1940
  locator: pp. 734–736
---
## Statement

Erdős space has small inductive dimension exactly one. Small inductive
dimension at most one means that there is a basis of open sets with
zero-dimensional frontiers.

## Proof

Every metric-ball frontier lies in the corresponding sphere, which is
[zero-dimensional](spheres.md). Zero-dimensionality passes to subspaces,
and metric balls form a basis. This gives small inductive dimension at most
one. Erdős space is [not zero-dimensional](../zero-dimensional.md), so its
small inductive dimension is exactly one. $\blacksquare$
