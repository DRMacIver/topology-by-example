---
name: If $\aleph_2<\mathfrak c$, then CH fails.
kind: general
status: lean
lean: TopologyByExample.CardinalArithmeticCases.above_aleph_two_implies_not_ch
axiom_implication:
  hypothesis: continuum-above-aleph-two
  conclusion: ~ch
---
## Statement

If $\aleph_2 < \mathfrak{c}$, then the [continuum hypothesis](../axioms/ch.md) fails.

## Proof

Since $\aleph_1 < \aleph_2 < \mathfrak{c}$, we have $\mathfrak{c} \ne \aleph_1$. $\blacksquare$
