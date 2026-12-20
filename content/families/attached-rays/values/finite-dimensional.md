---
property: finite-dimensional
value: true
status: lean
lean: TopologyByExample.AttachedRay.finiteDimensional
lean_proof: "TopologyByExample.AttachedRay.finiteDimensional (TopologyByExample.AttachedRay.vertex A)"
---
The compact CW-complex $[0,1]\times B$ has
[finite covering dimension](../../../theorems/cw-complex-compact-implies-finite-dimensional.md),
say at most $d$. Cover $\mathbb R$ by the open intervals of radius $2/3$
about the integers. Each point belongs to at most two intervals.
For a finite open cover of $\mathbb R\times B$, shrink its restriction
on each closed strip over the corresponding closed interval to an open
cover of multiplicity at most $d+1$ in that strip. Restrict to the open
strips and unite the pieces belonging to each original set. This gives
an open shrinking of multiplicity at most $2(d+1)$.
For the [closed subspace](locally-compact.md) $R(B)$, extend a given
finite open cover to ambient open sets and add the complement. Restrict
the shrinking back to $R(B)$. $\blacksquare$
