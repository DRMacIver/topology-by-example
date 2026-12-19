---
name: Swapping points in homogeneous Polish countable dense homogeneous spaces
kind: implication
hypotheses: [completely-metrizable, separable, homogeneous, countable-dense-homogeneous]
conclusion: bihomogeneous
status: lean
lean: TopologyByExample.PolishSpaces.homogeneous_polish_cdh_bihomogeneous
---
## Statement

Every [homogeneous](../properties/homogeneous.md)
[Polish](../properties/polish.md)
[countable dense homogeneous](../properties/countable-dense-homogeneous.md)
space is [bihomogeneous](../properties/bihomogeneous.md).

## Proof

If all components are singletons, the space is
[totally separated](separable-cdh-quasicomponents.md).
By homogeneity it is then
[strongly 2-homogeneous](homogeneous-totally-separated-implies-strongly-2-homogeneous.md),
so in particular [any two points can be exchanged](strongly-2-homogeneous-implies-bihomogeneous.md).

Otherwise homogeneity makes every component nontrivial.
These components are [clopen](separable-cdh-quasicomponents.md)
and [countable dense homogeneous](cdh-nontrivial-components.md).
Each is Polish, being closed in a Polish space. Thus each is
[strongly 2-homogeneous](connected-polish-cdh-implies-strongly-2-homogeneous.md).
Within a component, extend a swap by the identity. For points in different
components, [exchange the components](homogeneous-open-bihomogeneous-components.md)
using a homeomorphism carrying one point to the other and its inverse.
$\blacksquare$
