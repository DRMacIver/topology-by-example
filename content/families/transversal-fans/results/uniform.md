---
name: 'Finite intersections give weak uniformity'
order: 18
when: [sharp]
status: lean
lean: TopologyByExample.TransversalFans.Data.Sharp.weaklyUniform
---
## Statement

If any two distinct nodes have only finitely many common
tips, the standard basis is
[weakly uniform](../../../theorems/transversal-fan-uniform.md).

## Proof

Two nodes can occur together only in basic neighbourhoods
of common tips. At a given tip, the cutoff is bounded by the
levels of both nodes. The same bound from one node handles
a pair consisting of a node and a tip. No member contains two
distinct tips. $\blacksquare$
