---
name: 'The countable chain condition'
status: lean
lean: TopologyByExample.OrbitRepetition.ccc_iff
order: 10
---
## Statement

The space $R(X)$ satisfies the countable chain condition if and only if
$X^{\mathbb N}$ does.

## Proof

*From the full power.* Apply the [dense subspace theorem](../../../theorems/ccc-dense-subspace.md)
to the [dense inclusion](density.md).

*To the full power.* The [projection to even coordinates](retract.md)
is continuous and onto. Pulling a disjoint family of nonempty open sets
back along this projection gives a disjoint family of nonempty open
sets of the same size. $\blacksquare$
