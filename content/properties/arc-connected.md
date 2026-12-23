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

Being connected by embedded arcs strengthens both [path connectedness](path-connected.md) and [arc connectedness](arc-connected.md) by requiring the connecting map $[0, 1] \to X$ to be a topological embedding rather than merely continuous and injective. Because $[0, 1]$ is compact, the two notions of arc connectedness agree in every [Hausdorff](t2.md) space, where any continuous bijection onto its image is automatically a homeomorphism. Separating them therefore requires non-Hausdorff spaces, where a continuous injection from $[0, 1]$ can fail to have a continuous inverse.
