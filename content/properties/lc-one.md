---
name: $LC^1$
role: secondary
cross_ids:
  pi-base: P000232
lean: TopologyByExample.LocalHomotopy.LCOne (X)
lean_invariant: TopologyByExample.LocalHomotopy.LCOne.congr
forms:
  adjective: $LC^1$
  predicate: is $LC^1$
  negation: is not $LC^1$
  plural: are $LC^1$
  plural_negation: are not $LC^1$
---
## Definition

A space is **$LC^1$** if each neighbourhood $U$ of any point $x$
contains a [path connected](path-connected.md) neighbourhood $V$ of $x$
such that any two paths in $V$ with the same endpoints are homotopic in $U$
relative to their endpoints.

## Motivation

The $LC^1$ condition is the one-dimensional local homotopy connectedness property, strengthening [local path connectedness](locally-path-connected.md) and [semilocal simple connectedness](semilocally-simply-connected.md) by requiring small loops in a neighbourhood to be nullhomotopic inside a given larger neighbourhood. It is a local regularity condition used in covering space theory and algebraic topology to rule out wild local fundamental groups such as that of the Hawaiian earring. Every [$LC$](lc.md) space and every manifold or CW-complex is $LC^1$.
