---
name: Two open half-lines over a simply connected base with infinitely generated homology
family: peano-wings
hypothesis: [simple, euler, homology-tf, homology-infinite]
witness: {A: TopologyByExample.DoubleRay.Walk.telescope}
witness_proofs:
  simple: TopologyByExample.DyadicTelescope.simplyConnected
  euler: TopologyByExample.DyadicTelescope.euler
  homology-tf: TopologyByExample.DyadicTelescope.torsionFree
  homology-infinite: TopologyByExample.DyadicTelescope.infinite
order: 1
example: the dyadic mapping telescope of the five-sphere
example_name: the telescope with two open half-lines
construction: base
forms:
  subject: a space with two open half-lines over a simply connected base with infinitely generated homology
---
## Definition

Use the [two open half-lines](../../families/peano-wings/index.md)
over a simply connected base of vanishing Euler characteristic with
torsion-free integral homology that is not finitely generated.

Take the [dyadic telescope](../dyadic-telescope/index.md). On each
unit interval traverse the corresponding cylinder by a continuous
surjection onto $S^5\times[0,1]$ followed by the cylinder map.
Such a path exists by the [Hahn–Mazurkiewicz theorem](../../theorems/hahn-mazurkiewicz.md).
Add paths at
the ends to prescribe its endpoints, choosing the incoming point of
each cylinder to agree with the outgoing point of the preceding one
after gluing. These paths give a continuous surjection by local
finiteness. On $[n,n+1]$ the height is at least $n$, so a compact
set meets only finitely many of these images. Its preimage is bounded
and closed by continuity and Hausdorffness, so the map is proper.

## Description

The resulting space is [simply connected](../../families/peano-wings/values/simply-connected.md).
It preserves the [failure of finite generation](../../families/peano-wings/values/finitely-generated-homology.md)
[in degree five](../dyadic-telescope/finitely-generated-homology.md), while every continuous real function is
[constant](../../families/peano-wings/values/strongly-connected.md).
