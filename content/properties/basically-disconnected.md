---
name: Basically disconnected
aliases: []
role: secondary
cross_ids:
  pi-base: P000085
lean: TopologyByExample.BasicallyDisconnectedSpace X
lean_invariant: TopologyByExample.Homeomorph.basicallyDisconnectedSpace_iff
forms:
  adjective: basically disconnected
  predicate: is basically disconnected
  negation: is not basically disconnected
  plural: are basically disconnected
  plural_negation: are not basically disconnected
---
## Definition

A space $X$ is **basically disconnected** if every cozero set has open
closure. A *cozero set* is a set $\{x \in X : f(x) \ne 0\}$ for some
continuous $f : X \to \mathbb{R}$.

## Motivation

Basic disconnectedness weakens [extremal disconnectedness](../theorems/extremally-disconnected-implies-basically-disconnected.md) by asking only cozero sets, rather than all open sets, to have open closure. It thus depends only on the continuous real-valued functions and the closures of the sets where they are nonzero. Every [$P$-space](../theorems/p-space-implies-basically-disconnected.md) is basically disconnected, and every basically disconnected space is an [F-space](f-space.md) and [strongly zero-dimensional](../theorems/basically-disconnected-implies-strongly-zero-dimensional.md).
