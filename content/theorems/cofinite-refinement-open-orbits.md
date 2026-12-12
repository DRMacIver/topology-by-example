---
name: Cofinite refinement preserves openness of orbits
kind: transfer
operator: cofinite-refinement
rule: all-implies
property: open-orbits
status: lean
lean: TopologyByExample.CofiniteRefinement.openOrbitsSpace
---
## Statement

If $X$ has [open homeomorphism orbits](../properties/open-orbits.md), so does its
[cofinite refinement](../operators/cofinite-refinement.md) $R(X)$.

## Proof

Each orbit in $R(X)$ is a union of orbits in $X$, since all the original
homeomorphisms remain homeomorphisms. The latter orbits are open in $X$, hence also in
the refinement. $\blacksquare$
