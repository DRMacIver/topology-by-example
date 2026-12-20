---
name: Products of Menger spaces in the Miller model
kind: general
status: lean
axioms: [miller-principles]
lean: TopologyByExample.SelectionPrinciples.mengerProductive_of_miller
concerns:
  properties: [menger, metrizable, separable]
  operators: [product]
references:
  - source: zdomskyy-2018-menger
    locator: 'Theorem 1.1'
    note: 'Products of metrizable Menger spaces in the Miller model.'
---
## Statement

Assume [reaping, grouping and simultaneous approximation](../axioms/miller-principles.md),
as in the [Miller model](miller-model.md). The product of two
[separable](../properties/separable.md) [metrizable](../properties/metrizable.md)
[Menger](../properties/menger.md) spaces is Menger.

## Proof

Each factor is [second countable](separable-metrizable-implies-second-countable.md)
and [regular](metrizable-implies-regular.md). Reaping and grouping give
the [pointwise bounds](miller-menger-pointwise-bounds.md) for functions
with open sublevel sets in each coordinate. Together with simultaneous
approximation these are the hypotheses of the
[product theorem](miller-menger-products.md). $\blacksquare$

The result extends to [finite products of metrizable Menger spaces](menger-productivity-finite-products.md).
It gives countable additivity of
[finite Borel $\omega$-selection](menger-productivity-borel-omega-unions.md)
and [finite selection from open $\gamma$-covers to $\omega$-covers](menger-productivity-gamma-omega.md)
for sets of reals. On these spaces one can also
[replace $\gamma$-covers by $\tau$-covers](menger-productivity-tau-omega.md)
in the latter selection principle. In particular, the
[example under CH](full-sumset-gamma-omega.md) cannot occur in this model.

For Lindelöf Tychonoff spaces it also gives
[invariance of the Menger property under Markov equivalence](menger-productivity-markov-equivalence.md).
