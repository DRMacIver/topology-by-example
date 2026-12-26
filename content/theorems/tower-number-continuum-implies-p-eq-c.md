---
name: '$\mathfrak{t} = \mathfrak{c}$ implies $\mathfrak{p} = \mathfrak{c}$'
kind: general
status: lean
lean: TopologyByExample.CardinalCharacteristics.pseudoIntersectionNumber_eq_continuum_of_t_eq_c
axiom_implication:
  hypothesis: tower-number-continuum
  conclusion: pseudo-intersection-number-continuum
---
## Statement

If [the tower number equals the continuum](../axioms/tower-number-continuum.md),
then [the pseudo-intersection number equals the continuum](../axioms/pseudo-intersection-number-continuum.md).

## Proof

The [Malliaris–Shelah equality](pseudo-intersection-number-eq-tower-number.md)
gives $\mathfrak p=\mathfrak t=\mathfrak c$. $\blacksquare$
