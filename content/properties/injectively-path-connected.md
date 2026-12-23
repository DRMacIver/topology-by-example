---
name: Injectively path connected
role: main
cross_ids:
  steen-seebach: arc-connected
  pi-base: P000038
lean: TopologyByExample.InjectivelyPathConnectedSpace X
lean_invariant: TopologyByExample.Homeomorph.injectivelyPathConnectedSpace_iff
references:
  - {source: steen-seebach-2e, locator: "p. 29"}
forms:
  adjective: injectively path connected
  predicate: is injectively path connected
  negation: is not injectively path connected
  plural: are injectively path connected
  plural_negation: are not injectively path connected
---
## Definition

A space $X$ is **injectively path connected** if for any distinct points $x, y \in X$ there
is an injective continuous map $\gamma : [0, 1] \to X$ with $\gamma(0) = x$ and
$\gamma(1) = y$. In particular the empty space and every one-point space are
injectively path connected.

## Motivation

Arc connectedness strengthens [path connectedness](path-connected.md) by forbidding self-intersections in the connecting path, and both sit above [connectedness](connected.md). In Hausdorff spaces, path connectedness and arc connectedness are equivalent, because any continuous path between distinct points can be pared down to an embedded arc. The distinction between the two properties therefore isolates non-Hausdorff phenomena, where a space can be path connected yet admit no injective continuous map from $[0, 1]$ between certain points.

## Conventions

- Some authors call an injective path an *arc* and this property *arc
  connected*. Here an arc is an embedding of $[0, 1]$, a homeomorphism onto
  its image, and [arc connectedness](arc-connected.md) asks for arcs in that
  sense. In a Hausdorff space the two notions coincide: any closed
  subset of the compact space $[0, 1]$ is compact, so its image under a
  continuous map $\gamma$ is compact and hence closed in the Hausdorff subspace
  $\gamma([0, 1])$, making an injective continuous $\gamma$ a homeomorphism
  onto its image.
