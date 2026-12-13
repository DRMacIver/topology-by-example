---
value: independent
cases:
- axioms:
  - power-continuum-at-least-aleph-omega
  value: true
  status: lean
  lean: TopologyByExample.RudinArcSpace.cardinalityAtMostPowerContinuum_of_alephOmega_le
- axioms:
  - ~power-continuum-at-least-aleph-omega
  value: false
  status: lean
  lean: TopologyByExample.RudinArcSpace.not_cardinalityAtMostPowerContinuum_of_not_alephOmega_le
---
Since $|A(X)| = |X| = \aleph_\omega^{\aleph_0}$, we have $|A(X)| \le 2^{\mathfrak{c}}$ if and only if $\aleph_\omega \le 2^{\mathfrak{c}}$. $\blacksquare$
