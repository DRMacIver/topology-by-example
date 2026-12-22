---
name: '$\mathfrak{d} = \aleph_1$ implies $\mathfrak{b} = \aleph_1$'
kind: general
status: lean
lean: TopologyByExample.CardinalCharacteristics.dominatingNumber_eq_aleph_one_implies_boundingNumber_eq_aleph_one
axiom_implication:
  hypothesis: dominating-number-aleph-one
  conclusion: bounding-number-aleph-one
---
## Statement

[$\mathfrak{d} = \aleph_1$](../axioms/dominating-number-aleph-one.md) implies [$\mathfrak{b} = \aleph_1$](../axioms/bounding-number-aleph-one.md).

## Proof

Apply [the bounds](bounding-dominating-splitting-numbers.md) $\aleph_1 \le \mathfrak{b} \le \mathfrak{d}$ together with $\mathfrak{d} = \aleph_1$. $\blacksquare$
