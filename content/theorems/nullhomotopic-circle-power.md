---
name: "Detecting nullhomotopy after a finite covering of the circle"
kind: general
concerns: {properties: [weak-hausdorff, dim-at-most-one], spaces: [circle]}
status: lean
lean: TopologyByExample.MonotoneLight.nullhomotopic_of_power
---
## Statement

Let $X$ be [weak Hausdorff](../properties/weak-hausdorff.md) and of
[covering dimension at most one](../properties/dim-at-most-one.md).
For a continuous map $f:S^1\to X$ and a positive integer $n$, if
$z\mapsto f(z^n)$ is nullhomotopic, then $f$ is nullhomotopic.

## Proof

Form the mapping cone $M$ of the degree $n$ map by collapsing the
top of $I\times S^1$ to a point and identifying $(0,z)$ with $(0,w)$
exactly when $z^n=w^n$. The map
$$
 (t,z)\longmapsto \bigl(t,(1-t)z^n,t(1-t)z\bigr)
$$
into $I\times\mathbb C^2$ makes precisely these identifications.
By compactness its image realises the quotient. Thus $M$ is compact
and metrizable, and is connected and locally connected as a quotient
of the cylinder.

The given nullhomotopy descends to a map $F:M\to X$. On the base
circle, parametrised by $z^n\mapsto[(0,z)]$, it restricts to $f$.
Every continuous map $M\to S^1$ has a continuous real argument, since
its pullback to the cylinder has an [argument respecting the identifications](moore-space-argument.md).
Hence $F$ [factors through a dendrite](dendrite-factorisation.md).
The compact metrizable dendrite is separable and completely metrizable,
so its local connectedness gives
[local path connectedness](completely-metrizable-locally-connected-implies-locally-path-connected.md).
It is [contractible](no-circle-contraction.md), so $F$ and
its restriction to the base circle are nullhomotopic. $\blacksquare$
