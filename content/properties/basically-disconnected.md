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

Basic disconnectedness weakens [extremal disconnectedness](extremally-disconnected.md) by requiring open closures only for cozero sets rather than for all open sets. In the theory of rings of continuous functions $C(X)$, a Tychonoff space is basically disconnected if and only if $C(X)$ is conditionally $\sigma$-complete as a lattice, mirroring the characterisation of extremally disconnected spaces by conditional completeness. Every [extremally disconnected](extremally-disconnected.md) space and every [P-space](p-space.md) is basically disconnected, and every Tychonoff basically disconnected space is [zero-dimensional](zero-dimensional.md).
