---
name: Arc connected
aliases: []
role: main
cross_ids:
  steen-seebach: arc-connected
  pi-base: P000038
lean: TopologyByExample.ArcConnectedSpace X
lean_invariant: TopologyByExample.Homeomorph.arcConnectedSpace_iff
references:
  - {source: steen-seebach-2e, locator: "p. 29"}
forms:
  adjective: arc connected
  predicate: is arc connected
  negation: is not arc connected
  plural: are arc connected
  plural_negation: are not arc connected
---
## Definition

A space $X$ is **arc connected** if for any distinct points $x, y \in X$ there
is an injective continuous map $\gamma : [0, 1] \to X$ with $\gamma(0) = x$ and
$\gamma(1) = y$. In particular the empty space and every one-point space are
arc connected.

## Motivation

Arc connectedness strengthens [path connectedness](path-connected.md) by forbidding self-intersections in the connecting path, and both sit above [connectedness](connected.md). In Hausdorff spaces, path connectedness and arc connectedness are equivalent, because any continuous path between distinct points can be pared down to an embedded arc. The distinction between the two properties therefore isolates non-Hausdorff phenomena, where a space can be path connected yet admit no injective continuous map from $[0, 1]$ between certain points.

## Conventions

- Some authors require $\gamma$ to be an embedding, that is, a homeomorphism
  onto its image. In a Hausdorff space the two definitions coincide: any closed
  subset of the compact space $[0, 1]$ is compact, so its image under a
  continuous map $\gamma$ is compact and hence closed in the Hausdorff subspace
  $\gamma([0, 1])$, making an injective continuous $\gamma$ a homeomorphism
  onto its image.
