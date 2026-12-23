---
name: σ-connected
role: secondary
cross_ids:
  pi-base: P000189
lean: TopologyByExample.RadialMore.SigmaConnected X
lean_invariant: TopologyByExample.RadialMore.sigma_iff
forms:
  adjective: σ-connected
  predicate: is σ-connected
  negation: is not σ-connected
  plural: are σ-connected
  plural_negation: are not σ-connected
---
## Definition

A space is **σ-connected** if every countable partition into nonempty
closed sets has at most one part. This includes finite partitions.
Equivalently, whenever $f:X\to\mathbb N$ has closed fibres,
$f(x)=f(y)$ for any two points $x,y\in X$.

## Motivation

A σ-connected space is not a union of countably many, but at least two, disjoint nonempty closed sets. For finitely many sets this is [connectedness](../theorems/sigma-connected-implies-connected.md), so the property strengthens it. [Every continuum is σ-connected](../theorems/sierpinski-theorem.md), and so is every [path connected](../theorems/path-connected-implies-sigma-connected.md) space. The [cofinite topology on the natural numbers](../spaces/cofinite-naturals/index.md) is connected but not σ-connected, since it is the union of its points.
