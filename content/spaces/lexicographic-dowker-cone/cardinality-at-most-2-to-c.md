---
value: independent
cases:
- axioms:
  - power-continuum-at-least-aleph-omega
  value: true
  status: lean
  lean: TopologyByExample.LexicographicDowkerCone.cardinalityAtMostPowerContinuum_of_alephOmega_le
- axioms:
  - ~power-continuum-at-least-aleph-omega
  value: false
  status: lean
  lean: TopologyByExample.LexicographicDowkerCone.not_cardinalityAtMostPowerContinuum_of_not_alephOmega_le
---
The cone has the [cardinality of Rudin’s space](results/cardinality.md), and
[Rudin’s space has at most $2^{\mathfrak c}$ points](../rudin-dowker-space/cardinality-at-most-2-to-c.md)
exactly when $\aleph_\omega\leq2^{\mathfrak c}$. The two cases are this
[cardinal comparison](../../axioms/power-continuum-at-least-aleph-omega.md) and its negation. $\blacksquare$
