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

A product of nonempty metrizable spaces is fully T₄ if and only if at most
countably many of its factors are noncompact.

## Proof

Full T₄ implies normality, so the
[normality criterion](metric-products-normality-criterion.md) proves the
necessary condition. Conversely, the condition makes the product
[paracompact](metric-products-paracompactness-criterion.md) and normal.
A normal paracompact space is fully T₄. $\blacksquare$
