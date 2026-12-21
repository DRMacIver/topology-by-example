---
name: 'The continuum hypothesis implies $\mathfrak{d} = \aleph_1$'
kind: general
status: lean
lean: TopologyByExample.CardinalCharacteristics.ch_implies_dominatingNumber_eq_aleph_one
axiom_implication:
  hypothesis: ch
  conclusion: dominating-number-aleph-one
---
## Statement

The [continuum hypothesis](../axioms/ch.md) implies that the [dominating number is $\aleph_1$](../axioms/dominating-number-aleph-one.md).

## Proof

Apply [the bounds](bounding-dominating-splitting-numbers.md) $\aleph_1 \le \mathfrak{d} \le \mathfrak{c}$ together with $\mathfrak{c} = \aleph_1$. $\blacksquare$
