---
name: 'Two product theorems when $\mathfrak d=\aleph_1$'
kind: general
status: lean
lean: TopologyByExample.MichaelScale.products
concerns:
  properties: [productively-lindelof, menger, hurewicz]
axioms: [dominating-number-aleph-one]
references:
  - source: szewczak-tsaban-2017-general-menger
    locator: 'Proposition 3.12 and Theorem 3.13'
---
## Statement

Assume $\mathfrak d=\aleph_1$. Multiplication by a productively
Lindelöf space preserves both the Menger and the Hurewicz properties.

## Proof

The product with every Menger space is Lindelöf. This is exactly
the hypothesis needed for the [Menger](michael-products-menger.md)
and [Hurewicz](michael-products-hurewicz.md) conclusions. $\blacksquare$
