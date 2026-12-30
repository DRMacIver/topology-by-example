---
name: 'The two homeomorphism orbits'
order: 2
status: lean
lean: TopologyByExample.OrderedCantorPairs.orbit_iff
---
## Statement

Two points lie in the same orbit exactly when both are old or both
are new.

## Proof

The [description of all homeomorphisms](../../../theorems/ordered-pair-extension-homeomorphisms.md)
shows that every homeomorphism preserves the old subspace.
Conversely, any homeomorphism $g$ of the old Cantor space lifts
by sending $p_{ab}$ to $p_{g(a)g(b)}$. The old space is
[strongly 2-homogeneous](../../cantor-set/strongly-2-homogeneous.md),
so these lifts act transitively on each of the two parts. $\blacksquare$
