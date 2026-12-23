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

σ-connectedness strengthens [connectedness](connected.md) from forbidding finite partitions into nonempty closed sets to forbidding countably infinite ones. Sierpiński's theorem shows that every [compact](compact.md) [Hausdorff](t2.md) connected space (every continuum) is σ-connected, whereas non-compact connected spaces such as the real line can fail to be σ-connected (though $\mathbb{R}$ itself is σ-connected by the Baire category theorem). The property therefore separates continua and Baire-like connected spaces from weaker connected spaces that can be decomposed into countably many disjoint closed pieces.
