---
name: Nowhere locally compact
aliases: []
role: secondary
lean: TopologyByExample.NowhereLocallyCompactSpace X
lean_invariant: TopologyByExample.Homeomorph.nowhereLocallyCompactSpace_iff
forms:
  adjective: nowhere locally compact
  predicate: is nowhere locally compact
  negation: is not nowhere locally compact
  plural: are nowhere locally compact
  plural_negation: are not nowhere locally compact
---
## Definition

A space $X$ is **nowhere locally compact** if every [compact](compact.md)
subset of $X$ has empty interior.

Equivalently, no point of $X$ has a compact neighbourhood. In particular, the
empty space is vacuously nowhere locally compact, whereas every space with an
[isolated point](has-isolated-point.md) is not nowhere locally compact.

## Motivation

In a nowhere locally compact space no point has a compact neighbourhood, so local compactness fails everywhere and not just at exceptional points. The [rationals](../spaces/rationals/index.md) and the [Baire space $\mathbb N^{\mathbb N}$](../spaces/baire-space/index.md) are examples. In a [homogeneous](../theorems/homogeneous-not-weakly-locally-compact-implies-nowhere-locally-compact.md) space there is no middle ground: if one point has no compact neighbourhood, then none has. A nowhere locally compact space has [no isolated points](../theorems/has-isolated-point-implies-not-nowhere-locally-compact.md).
