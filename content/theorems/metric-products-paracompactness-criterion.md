---
name: Paracompactness of products of metrizable spaces
kind: general
status: lean
lean: TopologyByExample.paracompactSpace_pi_iff_countable_noncompact
concerns:
  properties: [paracompact, metrizable, compact]
references:
  - {source: stone-1948-products, locator: "Theorem 4, pp. 981–982"}
---
## Statement

A product of nonempty metrizable spaces is [paracompact](../properties/paracompact.md) if and only if at most countably many of its factors are noncompact.

## Proof

*At most countably many noncompact factors imply paracompactness.* Partition the index set into the noncompact factors and the compact factors, writing the product up to homeomorphism as $Y \times K$. The subproduct $Y$ of the noncompact factors is a countable product of metrizable spaces, hence metrizable and [paracompact](metrizable-implies-paracompact.md). The subproduct $K$ of the compact factors is compact by Tychonoff's theorem. Therefore $Y \times K$ is [paracompact](product-paracompact-compact.md).

*Paracompactness implies at most countably many noncompact factors.* Each metrizable factor is Hausdorff, so the product is Hausdorff. A [paracompact Hausdorff space is normal](paracompact-t2-implies-normal.md), so the [normality criterion for products of metrizable spaces](metric-products-normality-criterion.md) yields that at most countably many factors are noncompact. $\blacksquare$
