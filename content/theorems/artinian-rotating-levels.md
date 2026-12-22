---
name: A simultaneous rotation moving every point on successive finite levels
kind: general
concerns:
  properties: [artinian, t0, homeomorphism-fixed-point-property]
status: lean
lean: TopologyByExample.MarkedFibres.Moving.levels_motion
---
## Statement

Take the sequence of finite levels used in the
[construction of countable Artinian spaces with infinite homeomorphism group](artinian-countable-level-actions.md),
without the finite chain placed before the levels. Give this order
the lower set topology. For each of the four choices of commutativity
and torsion there is a [fixed-point-free homeomorphism](../properties/homeomorphism-fixed-point-property.md).

## Proof

Each level consists of three-point chains indexed cyclically, with
at least three indices. Advancing each index by one preserves the
order within the chains and the extra comparisons between successive
chains when present. Apply these rotations simultaneously on all
levels. They preserve the order between levels and have a simultaneous
inverse, so give a homeomorphism. Every point changes its index.
$\blacksquare$
