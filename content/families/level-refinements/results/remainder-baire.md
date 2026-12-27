---
name: The refined remainder is Baire
order: 8
status: lean
lean: TopologyByExample.LevelRefinement.Beta.baire_free
---
## Statement

The free ultrafilters form a Baire subspace of $X_h$.

## Proof

A nonempty open set in the refined remainder contains a
[nonempty ordinary open set](ordinary-interior.md). It follows that a
dense open set in the refined remainder has dense interior in the
ordinary remainder. Indeed, its intersection with any nonempty ordinary
open set is nonempty and refined open, so it contains a nonempty
ordinary open set.

Given a sequence of dense open sets in the refined remainder, take
these ordinary interiors. The ordinary remainder is
[compact](../../../spaces/stone-cech-remainder/compact.md) and
[Hausdorff](../../../spaces/stone-cech-remainder/t2.md), hence
[Baire](../../../theorems/regular-weakly-locally-compact-implies-baire.md).
Thus the intersection of the interiors meets every nonempty ordinary
open set. It therefore meets every nonempty refined open set as well.
$\blacksquare$
