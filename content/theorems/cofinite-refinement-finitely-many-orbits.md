---
name: Cofinite refinement preserves finiteness of the number of orbits
kind: transfer
operator: cofinite-refinement
rule: all-implies
property: finitely-many-orbits
status: lean
lean: TopologyByExample.CofiniteRefinement.finitelyManyOrbitsSpace
---
## Statement

If $X$ has [finitely many homeomorphism
orbits](../properties/finitely-many-orbits.md), so does its [cofinite
refinement](../operators/cofinite-refinement.md) $R(X)$.

## Proof

A finite set meeting every homeomorphism orbit of $X$ still meets every orbit in
$R(X)$ because every original homeomorphism acts on the refinement. $\blacksquare$
