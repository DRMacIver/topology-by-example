---
name: Stone's normality criterion for products of metrizable spaces
kind: general
status: lean
lean: TopologyByExample.normalSpace_pi_iff_countable_noncompact
concerns:
  properties: [normal, metrizable, compact]
references:
  - {source: stone-1948-products, locator: "Theorem 4, pp. 981–982"}
---
## Statement

A product of nonempty metrizable spaces is [normal](../properties/normal.md) if and only if at most countably many of its factors are noncompact.

## Proof

*At most countably many noncompact factors imply normality.* Partition the index set into the noncompact factors and the compact factors, so the product is homeomorphic to $Y \times K$, where $Y$ is the subproduct of the noncompact factors and $K$ is the subproduct of the compact factors. Because $Y$ is a countable (possibly empty or finite) product of metrizable spaces, $Y$ is metrizable and hence [paracompact](metrizable-implies-paracompact.md). By Tychonoff's theorem, $K$ is compact. Therefore $Y \times K$ is [paracompact](product-paracompact-compact.md). Since every metrizable space is Hausdorff, the product $Y \times K$ is Hausdorff as well, and a [paracompact Hausdorff space is normal](paracompact-t2-implies-normal.md).

*Normality implies at most countably many noncompact factors.* Every metrizable space is [paracompact](metrizable-implies-paracompact.md), and every [countably compact paracompact space is compact](paracompact-countably-compact-implies-compact.md), so a metrizable space is [countably compact](../properties/countably-compact.md) if and only if it is compact. If the product is normal, then by the [countable compactness criterion for normal products](normal-products-countably-compact-factors.md) all but at most countably many factors are countably compact, and hence compact. $\blacksquare$
