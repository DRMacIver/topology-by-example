---
name: Connected by embedded arcs
role: secondary
cross_ids:
  pi-base: P000095
lean: TopologyByExample.EmbeddedArcs.Connected X
lean_invariant: TopologyByExample.EmbeddedArcs.connected_iff
forms:
  adjective: connected by embedded arcs
  predicate: is connected by embedded arcs
  negation: is not connected by embedded arcs
  plural: are connected by embedded arcs
  plural_negation: are not connected by embedded arcs
---
## Definition

A space $X$ is **connected by embedded arcs** if for any two distinct
points $x,y\in X$ there is a homeomorphism $f$ from $[0,1]$ onto a
subspace of $X$ with $f(0)=x$ and $f(1)=y$. This includes the empty
space and the one-point space.

The weaker [arc connectedness](arc-connected.md) condition only asks
that $f$ be continuous and injective.
