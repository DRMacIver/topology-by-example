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

Semilocal simple connectedness is the exact local condition needed for the classical classification of covering spaces: a [path-connected](path-connected.md) and [locally path-connected](locally-path-connected.md) space admits a [simply connected](simply-connected.md) universal covering space if and only if it is semilocally simply connected. It is weaker than [local simple connectedness](locally-simply-connected.md), since loops need only be null-homotopic in $X$ rather than within $U$. Spaces such as the Hawaiian earring fail this condition at their accumulation point, where arbitrarily small neighbourhoods carry loops that remain essential in the whole space.
