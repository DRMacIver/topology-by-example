---
value: independent
cases:
- axioms:
  - power-continuum-at-least-aleph-omega
  value: true
  status: lean
  lean: TopologyByExample.RudinRealcompactification.cardinalityAtMostPowerContinuum_of_alephOmega_le
- axioms:
  - ~power-continuum-at-least-aleph-omega
  value: false
  status: lean
  lean: TopologyByExample.RudinRealcompactification.not_cardinalityAtMostPowerContinuum_of_not_alephOmega_le
---
By the [cardinality formula](results/cardinality.md), $|Y| = \aleph_\omega^{\aleph_0}$. Since $\aleph_\omega \le \aleph_\omega^{\aleph_0}$ and $(2^{\mathfrak{c}})^{\aleph_0} = 2^{\mathfrak{c}}$, we have $|Y| \le 2^{\mathfrak{c}}$ if and only if $\aleph_\omega \le 2^{\mathfrak{c}}$. The two cases are precisely this [cardinal comparison](../../axioms/power-continuum-at-least-aleph-omega.md) and its negation. $\blacksquare$
