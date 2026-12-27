---
name: 'Homotopies of the identity fix the origin'
status: lean
lean: TopologyByExample.HawaiianEarring.apply_origin_of_homotopic_id
order: 34
---
## Statement

If $f:E\to E$ is homotopic to the identity, then $f(o)=o$.

## Proof

The earring is [metrisable](../metrizable.md) and of
[dimension at most one](../dim-at-most-one.md).
Apply the [homotopy theorem for injections](../../../theorems/small-circles-homotopies.md)
to the identity, using [arbitrarily small circles at the origin](wild-point.md). $\blacksquare$
