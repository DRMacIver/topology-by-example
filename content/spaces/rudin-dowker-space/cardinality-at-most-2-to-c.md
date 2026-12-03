---
value: independent
cases:
- axioms:
  - power-continuum-at-least-aleph-omega
  value: true
  status: lean
  lean: TopologyByExample.RudinDowker.cardinalityAtMostPowerContinuum_of_alephOmega_le
- axioms:
  - ~power-continuum-at-least-aleph-omega
  value: false
  status: lean
  lean: TopologyByExample.RudinDowker.not_cardinalityAtMostPowerContinuum_of_not_alephOmega_le
---
The [comparison with the power set of the continuum](results/power-continuum-comparison.md) shows that $|X| \le 2^{\mathfrak{c}}$ if and only if $\aleph_\omega \le 2^{\mathfrak{c}}$. The two cases are precisely this [cardinal comparison](../../axioms/power-continuum-at-least-aleph-omega.md) and its negation. $\blacksquare$
