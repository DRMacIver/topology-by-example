---
name: 'Total separation when semilocal simple connectivity fails'
status: lean
lean: TopologyByExample.totallySeparated_homeomorphs_juliaSet
order: 31
---
## Statement

If $J_c$ fails to be semilocally simply connected, its homeomorphism
group with the compact-open topology is totally separated.

## Proof

As in the [homotopy equivalence theorem](homotopy-equivalences.md),
every point then has arbitrarily small circles. The
[total separation criterion](../../../theorems/small-circles-homeomorphisms.md)
applies since $J_c$ is metrizable of
[dimension at most one](../values/dim-at-most-one.md). $\blacksquare$
