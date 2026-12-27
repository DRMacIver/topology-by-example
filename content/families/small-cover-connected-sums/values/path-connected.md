---
property: path-connected
value: true
status: lean
lean: TopologyByExample.BlowUp.CoverExample.path
lean_proof: >-
  by let := TopologyByExample.BlowUp.CoverExample.path r; infer_instance
---
The [small cover](../../../spaces/rationally-acyclic-small-cover/rationally-acyclic.md)
and the [pair manifold](../../manifold-products/values/connected.md)
are path connected. Take paths coordinatewise in the power.
Removing the centre of a marked disk in either summand leaves
it path connected, since a path towards the centre meets
the path-connected punctured disk before its first visit to the
centre. The two
[punctured summands](../../../theorems/connected-sum-split-homology.md)
cover the sum and intersect along the open cylinder.
$\blacksquare$
