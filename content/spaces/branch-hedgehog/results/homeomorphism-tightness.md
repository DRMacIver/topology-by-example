---
name: Tightness continuum in the compact-open homeomorphism group
status: lean
lean: TopologyByExample.BranchHedgehog.Binary.group_tightness
---
## Statement

The compact-open homeomorphism group of the hedgehog has
tightness $\mathfrak c$. A family of involutions witnesses
the lower bound at the identity.

## Proof

Use the [family of involutions and compact tests](arm-involutions.md).
If the identity remains in the closure of a subfamily,
then for every $r\in 2^{\mathbb N}$ some member of that
subfamily sends $K_r$ into $U$. Indeed, this condition defines
a compact-open neighbourhood of the identity.

Each involution passes only finitely many of the tests, so
the subfamily has cardinality at least $\mathfrak c$.
There are [at most $\mathfrak c$ continuous self-maps](compact-open-tightness.md),
which gives the matching upper bound. $\blacksquare$
