---
name: Cut point and dispersion point
aliases: [cut point, non-cut point, dispersion point, explosion point]
topics: [connectedness]
summary: Points whose removal disconnects a connected space (cut points) or destroys all nontrivial connectedness (dispersion points).
---
## Definition

Let $X$ be a [connected](../properties/connected.md) topological space and $p \in X$.

- $p$ is a **cut point** of $X$ if $X \setminus \{p\}$ is disconnected; otherwise $p$ is a **non-cut point**. A connected space in which every point is a cut point is a [cut-point space](../properties/cut-point-space.md), and one that has at least one cut point [has a cut point](../properties/has-cut-point.md).
- $p$ is a **dispersion point** (or **explosion point**) of $X$ if $X$ has at least two points and $X \setminus \{p\}$ is [totally disconnected](../properties/totally-disconnected.md) (every connected subset of $X \setminus \{p\}$ has at most one point).

## Related properties and examples

A space with a dispersion point is necessarily [biconnected](../properties/biconnected.md) (connected with at least two points and not the union of two disjoint connected subsets of size at least two), because any two disjoint connected subsets of size at least two would leave one disjoint from the dispersion point. Every nontrivial [compact](../properties/compact.md) Hausdorff connected space has at least two non-cut points, so no compact Hausdorff space has a dispersion point. The classical example of a space with a dispersion point is the [Knaster–Kuratowski fan](../spaces/knaster-kuratowski-fan/index.md), and the property of possessing one is [has a dispersion point](../properties/has-dispersion-point.md).
