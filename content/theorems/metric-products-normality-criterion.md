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

A product of nonempty metrizable spaces is normal if and only if at most
countably many of its factors are noncompact.

## Proof

A metrizable space is countably compact if and only if it is compact.
Indeed, metrizable spaces are paracompact, and a
[countably compact paracompact space is compact](paracompact-countably-compact-implies-compact.md).
The forward implication therefore follows from the
[countable compactness obstruction](normal-products-countably-compact-factors.md).

For the converse, split the product into the subproduct of noncompact
factors and the subproduct of compact factors. The former is a countable
product of metrizable spaces, hence metrizable and paracompact. The latter
is compact Hausdorff. Their product is paracompact and Hausdorff, hence
normal. $\blacksquare$
