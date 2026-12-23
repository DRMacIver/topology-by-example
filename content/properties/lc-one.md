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

The $LC^1$ condition concerns small paths and small loops: paths can be found, and loops can be shrunk, without leaving a given neighbourhood. It implies [local path connectedness](../theorems/lc-one-implies-locally-path-connected.md) and [semilocal simple connectedness](../theorems/lc-one-implies-semilocally-simply-connected.md), the two local hypotheses in the classification of covering spaces. Every [locally simply connected](../theorems/locally-simply-connected-implies-lc-one.md) space satisfies it, and so does every [$LC$](../theorems/lc-implies-lc-one.md) space. The [Hawaiian earring](../spaces/hawaiian-earring/index.md) is locally path connected but not $LC^1$.
