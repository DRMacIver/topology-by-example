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

Otherwise the
[components are open](homogeneous-cdh-open-components.md),
so the [open-component case](homogeneous-polish-cdh-open-components-implies-bihomogeneous.md)
gives the required point swaps. $\blacksquare$
