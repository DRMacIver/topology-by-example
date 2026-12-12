---
name: Finite orbit counts pass to the one-point compactification
kind: transfer
operator: one-point-compactification
rule: all-implies
property: finitely-many-orbits
status: lean
lean: TopologyByExample.OnePointActions.finiteOrbits
---
## Statement

If $X$ has [finitely many homeomorphism orbits](../properties/finitely-many-orbits.md),
then so does its [one-point compactification](../operators/one-point-compactification.md) $X^*$.

## Proof

Extend each homeomorphism of $X$ by fixing $\infty$. This gives a
homeomorphism since both the map and its inverse preserve open sets
of $X$ and closed compact subsets of $X$.

Adding $\infty$ to a finite set meeting all orbits in $X$ therefore
gives a finite set meeting all orbits in $X^*$. $\blacksquare$
