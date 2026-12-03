---
name: $\aleph_\omega\leq\mathfrak c$ implies $\aleph_\omega\leq2^{\mathfrak c}$
kind: general
status: lean
lean: TopologyByExample.alephOmega_le_power_continuum_of_le_continuum
axiom_implication:
  hypothesis: continuum-at-least-aleph-omega
  conclusion: power-continuum-at-least-aleph-omega
---
## Statement

If [$\aleph_\omega \le \mathfrak{c}$](../axioms/continuum-at-least-aleph-omega.md), then [$\aleph_\omega \le 2^{\mathfrak{c}}$](../axioms/power-continuum-at-least-aleph-omega.md).

## Proof

Cantor’s theorem gives $\mathfrak c<2^{\mathfrak c}$, so the claimed inequality follows by transitivity. $\blacksquare$
