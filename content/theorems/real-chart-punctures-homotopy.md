---
name: 'Deleting a closed discrete set of points with real charts induces injections on homotopy groups'
kind: general
concerns:
  properties: [path-connected, locally-one-euclidean, simply-connected, aspherical]
status: lean
lean: TopologyByExample.LineBridges.Punctures.injective
---
## Statement

Let $U$ be an open [path connected](../properties/path-connected.md)
subspace of $X$. Suppose $X\setminus U$ is discrete and each of
its points has an open neighbourhood in $X$ homeomorphic to an
open interval. Then the inclusion $U\to X$ induces injections
on all homotopy groups, at every basepoint in $U$.

## Proof

More generally, let $K$ be compact Hausdorff and $A\subseteq K$
closed. Two maps $K\to U$ homotopic in $X$ relative to $A$ are
already homotopic in $U$ relative to $A$. Apply
[relative extension](real-chart-punctures-relative-extension.md)
to the given homotopy on $[0,1]\times K$, fixing
$$
(\{0,1\}\times K)\cup([0,1]\times A).
$$
For homotopy groups take $K$ to be a finite-dimensional cube
and $A$ its boundary. $\blacksquare$
