---
name: Arc connected
role: secondary
cross_ids:
  pi-base: P000095
lean: TopologyByExample.ArcConnectedSpace X
lean_invariant: TopologyByExample.EmbeddedArcs.connected_iff
forms:
  adjective: arc connected
  predicate: is arc connected
  negation: is not arc connected
  plural: are arc connected
  plural_negation: are not arc connected
---
## Definition

An **arc** in a space $X$ is a homeomorphism $f$ from $[0,1]$ onto a
subspace of $X$; it joins $f(0)$ to $f(1)$. A space $X$ is **arc connected**
if any two distinct points $x,y\in X$ are joined by an arc. This includes the
empty space and the one-point space.

The weaker condition of [injective path connectedness](injectively-path-connected.md)
asks only that $f$ be continuous and injective. The two coincide for
[Hausdorff spaces](../theorems/injectively-path-connected-t2-implies-arc-connected.md).

## Motivation

Arc connectedness strengthens [path connectedness](path-connected.md) by asking for an embedded copy of $[0,1]$ between any two distinct points. It implies [injective path connectedness](../theorems/arc-connected-implies-injectively-path-connected.md), where the connecting path need only be injective, and the two agree in [Hausdorff](../theorems/injectively-path-connected-t2-implies-arc-connected.md) spaces, where a continuous injection from a compact space is an embedding. In fact every [path connected weak Hausdorff space is arc connected](../theorems/path-connected-weak-hausdorff-implies-arc-connected.md). Outside these spaces the properties differ: the [indiscrete topology on the reals](../spaces/indiscrete-reals/index.md) contains injective paths but no arcs.
