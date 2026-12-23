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

Nowhere locally compact spaces sit at the opposite extreme from [locally compact](locally-compact.md) spaces, capturing spaces in which local compactness fails everywhere rather than merely at isolated bad points. Standard examples include the [rationals](../spaces/rationals/index.md), the irrationals, and infinite-dimensional normed spaces. In [homogeneous](homogeneous.md) spaces, failure of local compactness at a single point forces the space to be nowhere locally compact.
