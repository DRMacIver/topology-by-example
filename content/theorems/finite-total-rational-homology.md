---
name: Finite generation of integral homology gives finite-dimensional rational homology
kind: general
concerns:
  properties: [finitely-generated-homology, euler-characteristic-zero]
status: lean
lean: TopologyByExample.IndependentProjection.finiteRationalHomology_of_fg
---
## Statement

If $X$ has [finitely generated total homology](../properties/finitely-generated-homology.md),
then the rational singular homology groups $H_n(X;\mathbb{Q})$ are finite-dimensional
and vanish in all sufficiently high degrees.

## Proof

A rational cycle is a finite sum of singular simplices with rational coefficients.
Multiplying by a common positive denominator gives an integral cycle, since
the boundary map has integer coefficients. Its class is an integral linear
combination of the chosen generators of $H_n(X;\mathbb{Z})$. Passing to rational
coefficients and dividing by the denominator expresses the original class
in the span of their images. Thus a finite generating set gives a finite
spanning set, and in every degree where integral homology vanishes the empty
set suffices. $\blacksquare$
