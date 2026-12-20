---
name: Connected analytic subspaces when strong 2-homogeneity fails
kind: general
concerns:
  properties: [connected, separable, countable-dense-homogeneous, strongly-2-homogeneous, regular, polish]
status: lean
lean: TopologyByExample.HomogeneousCut.subsingleton_of_failure
---
## Statement

Let $X$ be connected, separable, regular and
[countable dense homogeneous](../properties/countable-dense-homogeneous.md).
If $X$ fails strong $2$-homogeneity, any continuous map from a Polish
space to $X$ with connected image has at most one value.

## Proof

Take the [continuous bijection to the line](connected-cdh-meagre-coordinates.md)
sending each such image to a meagre set. A connected subset of the
real line containing two distinct points contains the open interval
between them and cannot be meagre. $\blacksquare$
