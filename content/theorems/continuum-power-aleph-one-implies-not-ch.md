---
name: If $2^{\aleph_1}=\mathfrak c$, then CH fails.
kind: general
status: lean
lean: TopologyByExample.CardinalArithmeticCases.power_aleph_one_implies_not_ch
axiom_implication:
  hypothesis: continuum-power-aleph-one
  conclusion: ~ch
---
## Statement

If $2^{\aleph_1} = \mathfrak{c}$, then the [continuum hypothesis](../axioms/ch.md) fails.

## Proof

By Cantor's theorem, $\aleph_1 < 2^{\aleph_1} = \mathfrak{c}$, so $\mathfrak{c} \ne \aleph_1$. $\blacksquare$
