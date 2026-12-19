---
name: Strong 2-homogeneity in regular analytic countable dense homogeneous spaces
kind: general
concerns:
  properties: [separable, countable-dense-homogeneous, regular, polish, homogeneous, connected, totally-disconnected, strongly-2-homogeneous]
status: lean
lean: TopologyByExample.HomogeneousCut.strongly_two_iff
---
## Statement

Let $X$ be regular, [countable dense homogeneous](../properties/countable-dense-homogeneous.md)
and a continuous image of a Polish space. Then $X$ is
[strongly $2$-homogeneous](../properties/strongly-2-homogeneous.md)
if and only if it is homogeneous and either connected or totally disconnected.

## Proof

Strong $2$-homogeneity gives homogeneity by taking each ordered pair of
distinct points to its reverse. If some two distinct points lie in one
component, so must every two by
[preservation of components](homeomorphisms-preserve-components.md).
This gives connectedness. Otherwise all components are singletons.

Conversely the hypotheses ensure that any two ordered pairs of
distinct points satisfy the [ordered pair criterion](analytic-cdh-ordered-pairs.md). $\blacksquare$
