---
name: 'The homeomorphism group has tightness $\mathfrak c$ in the compact-open topology'
status: lean
lean: TopologyByExample.BranchHedgehog.Binary.group_tightness
---
## Statement

The homeomorphism group of the [hedgehog with branch-dependent neighbourhoods](../index.md),
with the compact-open topology, has [tightness](../../../theorems/compact-open-tightness-characterization.md) $\mathfrak c$.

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

The lower bound is thus witnessed at the identity by a family of involutions.
