---
name: If $\mathfrak c=\aleph_2$, then CH fails.
kind: general
status: lean
lean: TopologyByExample.CardinalArithmeticCases.aleph_two_implies_not_ch
axiom_implication:
  hypothesis: continuum-aleph-two
  conclusion: ~ch
---
## Statement

If $\mathfrak{c} = \aleph_2$, then the [continuum hypothesis](../axioms/ch.md) fails.

## Proof

Since $\aleph_1 < \aleph_2$, we have $\mathfrak{c} = \aleph_2 \ne \aleph_1$. $\blacksquare$
