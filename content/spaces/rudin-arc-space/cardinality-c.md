---
value: independent
cases:
- axioms:
  - continuum-at-least-aleph-omega
  value: true
  status: lean
  lean: TopologyByExample.RudinArcSpace.cardinalityContinuum_of_alephOmega_le
- axioms:
  - ~continuum-at-least-aleph-omega
  value: false
  status: lean
  lean: TopologyByExample.RudinArcSpace.not_cardinalityContinuum_of_not_alephOmega_le
---
The complete arc space over $X$ has cardinality $|X| + |X|^2 \cdot \mathfrak{c} = |X| = \aleph_\omega^{\aleph_0}$, since $|X| \ge \mathfrak{c}$. Thus $|A(X)| = \mathfrak{c}$ if and only if $\aleph_\omega \le \mathfrak{c}$. $\blacksquare$
