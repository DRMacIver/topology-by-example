---
value: independent
cases:
- axioms:
  - continuum-at-least-aleph-omega
  value: true
  status: lean
  lean: TopologyByExample.RudinDowker.cardinalityContinuum_of_alephOmega_le
- axioms:
  - ~continuum-at-least-aleph-omega
  value: false
  status: lean
  lean: TopologyByExample.RudinDowker.not_cardinalityContinuum_of_not_alephOmega_le
---
The [cardinality formula](results/cardinality.md) gives $|X|=\mathfrak c$ exactly when $\aleph_\omega\leq\mathfrak c$. The two cases are precisely this [cardinal comparison](../../axioms/continuum-at-least-aleph-omega.md) and its negation. $\blacksquare$
