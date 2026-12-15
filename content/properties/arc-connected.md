---
name: Arc connected
aliases: [injectively path connected]
role: main
cross_ids:
  steen-seebach: arc-connected
  pi-base: P000038
lean: TopologyByExample.InjectivelyPathConnectedSpace X
lean_invariant: TopologyByExample.Homeomorph.injectivelyPathConnectedSpace_iff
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

## Conventions

- Some authors require $\gamma$ to be an embedding, that is, a homeomorphism
  onto its image. In a Hausdorff space the two definitions coincide: any closed
  subset of the compact space $[0, 1]$ is compact, so its image under a
  continuous map $\gamma$ is compact and hence closed in the Hausdorff subspace
  $\gamma([0, 1])$, making an injective continuous $\gamma$ a homeomorphism
  onto its image.
