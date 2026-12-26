---
name: Locally a Euclidean half-line
role: secondary
counted: false
cross_ids:
  pi-base: P000241
lean: "TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))"
lean_invariant: TopologyByExample.LocalModels.charts_iff
forms:
  adjective: locally a Euclidean half-line
  predicate: is locally a Euclidean half-line
  negation: is not locally a Euclidean half-line
  plural: are locally a Euclidean half-line
  plural_negation: are not locally a Euclidean half-line
---
## Definition

A space is **locally a Euclidean half-line** if each point has an open
neighbourhood homeomorphic to an open subset of $[0,\infty)$.
The image can be shrunk to a half-open interval at zero or to an open
interval at any other point.

## Motivation

This is the one-dimensional case of being [locally Euclidean with boundary](../theorems/locally-half-line-implies-locally-n-euclidean-half-space.md): every point has a neighbourhood like the line or like a closed half-line. It allows endpoints, which being [locally 1-Euclidean](../theorems/locally-one-euclidean-implies-locally-half-line.md) does not. The [unit interval](../spaces/unit-interval/index.md) has the first property but not the second. Every such space is [locally orderable](../theorems/locally-half-line-implies-locally-orderable.md) and has [no isolated points](../theorems/locally-half-line-implies-not-has-isolated-point.md).
