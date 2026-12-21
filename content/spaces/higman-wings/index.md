---
name: Two open half-lines over an acyclic base with infinitely generated fundamental group
family: peano-wings
hypothesis: [acyclic, group-tf, group-infinite]
witness: {A: TopologyByExample.DoubleRay.Walk.higman}
witness_proofs:
  acyclic: TopologyByExample.AttachedRay.higman_acyclic
  group-tf: TopologyByExample.DoubleRay.Walk.higman_torsionFree
  group-infinite: TopologyByExample.AttachedRay.higman_not_finitelyGenerated
order: 2
example: the ray of four-block Higman complexes
example_name: the Higman ray with two open half-lines
construction: base
forms:
  subject: a space with two open half-lines over an acyclic base with infinitely generated fundamental group
---
## Definition

Use the [two open half-lines](../../families/peano-wings/index.md)
over an acyclic base whose fundamental group is torsion-free
and not finitely generated.

Take the [Higman ray](../higman-ray/index.md). On the $n$th unit
interval first traverse the entire complex at $n$ by a loop at its
attachment vertex. Such a loop exists by the [Hahn–Mazurkiewicz
theorem](../../theorems/hahn-mazurkiewicz.md) and path connectedness of the compact metrizable locally
connected complex. Then follow the spine from $n$ to $n+1$.
The paths fit together to give a continuous surjection. The path
on $[n,n+1]$ stays at height at least $n$. A compact set has bounded
height so its preimage is bounded, and closed by continuity and
Hausdorffness.

The ray is a [CW-complex](../../families/attached-rays/values/cw-complex.md)
and hence [locally contractible](../../theorems/cw-complex-implies-locally-contractible.md).
It is Hausdorff, [finite-dimensional](../../families/attached-rays/values/finite-dimensional.md)
and [aspherical](../../families/attached-rays/values/aspherical.md).
Thus its fundamental group is [torsion-free](../../theorems/finite-dimension-torsion-r1.md).

## Description

The resulting space is [acyclic](../../families/peano-wings/values/acyclic.md),
yet its [fundamental group is not finitely generated](../../families/peano-wings/values/finitely-generated-fundamental-group.md).
