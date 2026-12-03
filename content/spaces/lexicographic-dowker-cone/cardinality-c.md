---
value: independent
cases:
- axioms:
  - continuum-at-least-aleph-omega
  value: true
  status: lean
  lean: TopologyByExample.LexicographicDowkerCone.cardinalityContinuum_of_alephOmega_le
- axioms:
  - ~continuum-at-least-aleph-omega
  value: false
  status: lean
  lean: TopologyByExample.LexicographicDowkerCone.not_cardinalityContinuum_of_not_alephOmega_le
---
The cone has the [cardinality of Rudin’s space](results/cardinality.md), and
[Rudin’s space has cardinality $\mathfrak c$](../rudin-dowker-space/cardinality-c.md)
exactly when $\aleph_\omega\leq\mathfrak c$. The two cases are this
[cardinal comparison](../../axioms/continuum-at-least-aleph-omega.md) and its negation. $\blacksquare$
