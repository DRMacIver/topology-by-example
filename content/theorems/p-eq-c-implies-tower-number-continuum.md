---
name: '$\mathfrak{p} = \mathfrak{c}$ implies $\mathfrak{t} = \mathfrak{c}$'
kind: general
status: lean
lean: TopologyByExample.CardinalCharacteristics.towerNumber_eq_continuum_of_p_eq_c
axiom_implication:
  hypothesis: pseudo-intersection-number-continuum
  conclusion: tower-number-continuum
references:
  - source: handbook-set-theoretic-topology
    locator: Chapter 3 (van Douwen), Theorem 3.1(a)
---
## Statement

[$\mathfrak{p} = \mathfrak{c}$](../axioms/pseudo-intersection-number-continuum.md) implies [$\mathfrak{t} = \mathfrak{c}$](../axioms/tower-number-continuum.md).

## Proof

Every tower has the strong finite intersection property and no pseudo-intersection, so $\mathfrak{p} \le \mathfrak{t} \le \mathfrak{c}$. Thus $\mathfrak{p} = \mathfrak{c}$ implies $\mathfrak{t} = \mathfrak{c}$. $\blacksquare$
