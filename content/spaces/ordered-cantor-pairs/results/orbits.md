---
name: 'The homeomorphism orbits are the set of old points and the set of new points'
order: 2
status: lean
lean: TopologyByExample.OrderedCantorPairs.orbit_iff
---
## Statement

Let $K$ be the [ordered pair extension](../index.md) of Cantor space $C$.
Two points of $K$ lie in the same orbit of the homeomorphism group of $K$
exactly when both are old, that is, in $C$, or both are new, that is, of
the form $p_{ab}$.

## Proof

The [description of all homeomorphisms](../../../theorems/ordered-pair-extension-homeomorphisms.md)
shows that every homeomorphism preserves the old subspace.
Conversely, any homeomorphism $g$ of the old Cantor space lifts
by sending $p_{ab}$ to $p_{g(a)g(b)}$. The old space is
[strongly 2-homogeneous](../../cantor-set/strongly-2-homogeneous.md),
so these lifts act transitively on each of the two parts. $\blacksquare$
