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

If $2^{\aleph_1}=\mathfrak c$, then CH fails.

## Proof

Cantor’s theorem gives $\aleph_1<2^{\aleph_1}=\mathfrak c$. $\blacksquare$
