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

A product of nonempty metrizable spaces is paracompact if and only if at
most countably many of its factors are noncompact.

## Proof

The product is Hausdorff, so paracompactness implies normality; the
[normality criterion](metric-products-normality-criterion.md) then gives
countability of the noncompact factors. Conversely, split the product into
a countable metrizable subproduct and a compact subproduct. A product of a
paracompact space and a compact space is paracompact. $\blacksquare$
