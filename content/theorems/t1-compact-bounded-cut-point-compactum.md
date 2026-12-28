---
name: An obstruction on a compact subspace of a T₁ cut-point space
kind: general
concerns:
  properties: [t1, cut-point-space, compact-bounded, delta-set-space, sigma-discrete]
status: lean
lean: TopologyByExample.CutPointSpace.compact_obstruction
---
## Statement

Every [compact-bounded](../properties/compact-bounded.md)
[$T_1$](../properties/t1.md)
[cut-point space](../properties/cut-point-space.md) contains a compact
subspace which is neither a [$\Delta$-space](../properties/delta-set-space.md)
nor [σ-discrete](../properties/sigma-discrete.md).

## Proof

Start with a [closed band](t1-cut-point-closed-bands.md) and recursively
choose two disjoint subbands of each band already chosen. These
countably many closed sets have nonempty interiors. By compact-boundedness
some compact set $K$ meets all those interiors.

The traces of the bands on $K$ are nonempty closed sets. For each
point of $K$ and each band, one of its two chosen subbands misses
that point. The [closed refinement theorem](compact-discrete-covers-closed-refinements.md)
therefore rules out both properties on $K$. $\blacksquare$
