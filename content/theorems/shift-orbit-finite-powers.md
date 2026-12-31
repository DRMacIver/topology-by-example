---
name: 'Finite powers of distinct members of a separated sequence of lifted orbits have only discrete common subspaces'
kind: general
concerns:
  properties: [countable, homogeneous, discrete, countable-pi-weight]
status: lean
lean: TopologyByExample.ShiftOrbit.Action.Separated.common_powers
---
## Statement

Let $X_\alpha,X_\beta$ be distinct members of a
[separated sequence](ordered-shift-orbit-family.md) of
[lifted orbits](shift-orbit-topology.md), and let $m,n$ be finite. Every
space that embeds in both $X_\alpha^m$ and $X_\beta^n$ is
[discrete](../properties/discrete.md).

## Proof

Suppose $\alpha<\beta$ and $Z$ embeds in both powers. Each coordinate
of the second embedding is a continuous map from a subspace of the
first power into $X_\beta$. It is therefore locally constant.
Intersecting finitely many neighbourhoods shows that the entire
second embedding is locally constant. Its injectivity makes $Z$
discrete. $\blacksquare$
