---
name: 'Products of metrizable spaces with the D-property under CH'
kind: general
status: lean
lean: TopologyByExample.WideDiscrete.under_ch
concerns:
  properties: [metrizable, van-douwen-d-space, compact]
axioms: [ch]
references:
  - {source: qagt-v35n1-p1-tkachuk, locator: 'Problem 44, p. 24', note: 'The question about the real power.'}
---
## Statement

Assume the [continuum hypothesis](../axioms/ch.md). A nonempty
product of metrizable spaces is a
[D-space](../properties/van-douwen-d-space.md) if and only if at most
countably many factors are noncompact. In particular,
$\mathbb R^{\omega_1}$ fails the D-property.

## Proof

*Bounding the number of factors.* By the [bound on noncompact factors](noncompact-factors-of-d-products.md),
their number is less than $\mathfrak c=\aleph_1$.

*Recovering the D-property.* The product of countably many metrizable spaces is metrizable,
hence a D-space. The remaining product is compact. To see that
multiplication by a compact space preserves the D-property,
choose finitely many members of a neighbourhood assignment at
each compact fibre to cover it. Their union contains the inverse
image of a neighbourhood of the base point. Apply the D-property
to these neighbourhoods in the base. The finitely many selected
points over each point of the resulting closed discrete kernel
form a closed discrete kernel in the product. $\blacksquare$
