---
name: 'Parabolic parameters are algebraic'
status: lean
lean: TopologyByExample.isAlgebraic_of_parabolic
order: 43
---
## Statement

Every parabolic parameter is algebraic over $\mathbb Q$.

## Proof

Raise the return map to the order of the root of unity that
occurs as multiplier. The resulting return has multiplier one.
For that return time, the [nonzero multiplier resultant](../../../families/filled-quadratic-julia-sets/results/multiplier-fibres.md)
with $\mu=1$ vanishes at the given parameter. Its coefficients are
rational since the two polynomials used to form it have integer
coefficients in the parameter and the dynamical variable. $\blacksquare$
