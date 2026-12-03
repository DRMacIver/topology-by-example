---
value: independent
cases:
- axioms:
  - continuum-at-least-aleph-omega
  value: true
  status: lean
  lean: TopologyByExample.RudinRealcompactification.cardinalityContinuum_of_alephOmega_le
- axioms:
  - ~continuum-at-least-aleph-omega
  value: false
  status: lean
  lean: TopologyByExample.RudinRealcompactification.not_cardinalityContinuum_of_not_alephOmega_le
---
By the [cardinality formula](results/cardinality.md), $|Y| = \aleph_\omega^{\aleph_0}$, which is at least both $\aleph_\omega$ and $2^{\aleph_0} = \mathfrak{c}$. Since $\mathfrak{c}^{\aleph_0} = \mathfrak{c}$, we have $|Y| = \mathfrak{c}$ if and only if $\aleph_\omega \le \mathfrak{c}$. The two cases are precisely this [cardinal comparison](../../axioms/continuum-at-least-aleph-omega.md) and its negation. $\blacksquare$
