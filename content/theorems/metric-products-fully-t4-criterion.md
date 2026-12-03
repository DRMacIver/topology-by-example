---
name: Full T₄ for products of metrizable spaces
kind: general
status: lean
lean: TopologyByExample.fullyT4Space_pi_iff_countable_noncompact
concerns:
  properties: [fully-t4, metrizable, compact]
references:
  - {source: stone-1948-products, locator: "Theorem 4, pp. 981–982"}
---
## Statement

A product of nonempty metrizable spaces is [fully T₄](../properties/fully-t4.md) if and only if at most countably many of its factors are noncompact.

## Proof

*At most countably many noncompact factors imply full T₄.* If at most countably many factors are noncompact, then the product is [paracompact](metric-products-paracompactness-criterion.md) and [normal](metric-products-normality-criterion.md). Every [normal paracompact space is fully T₄](normal-paracompact-implies-fully-t4.md).

*Full T₄ implies at most countably many noncompact factors.* Every [fully T₄ space is normal](fully-t4-implies-normal.md), so the [normality criterion for products of metrizable spaces](metric-products-normality-criterion.md) yields that at most countably many factors are noncompact. $\blacksquare$
