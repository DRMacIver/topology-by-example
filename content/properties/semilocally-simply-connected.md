---
name: Semilocally simply connected
role: secondary
cross_ids:
  pi-base: P000229
lean: TopologyByExample.LocalHomotopy.SemiSimple (X)
lean_invariant: TopologyByExample.LocalHomotopy.SemiSimple.congr
forms:
  adjective: semilocally simply connected
  predicate: is semilocally simply connected
  negation: is not semilocally simply connected
  plural: are semilocally simply connected
  plural_negation: are not semilocally simply connected
---
## Definition

A space $X$ is **semilocally simply connected** if each point $x$ has a
neighbourhood $U$ such that every loop in $U$ based at $x$ contracts in
$X$ through loops based at $x$.

## Motivation

Each point of a semilocally simply connected space has a neighbourhood whose loops can all be contracted in the whole space. This is the hypothesis that, for connected and [locally path connected](locally-path-connected.md) spaces, decides whether there is a [simply connected](simply-connected.md) covering space. It holds in every space that is [weakly locally simply connected](../theorems/weakly-locally-simply-connected-implies-semilocally-simply-connected.md) or [$LC^1$](../theorems/lc-one-implies-semilocally-simply-connected.md). The [Hawaiian earring](../spaces/hawaiian-earring/index.md) fails it, because every neighbourhood of its common point contains loops that cannot be contracted.
