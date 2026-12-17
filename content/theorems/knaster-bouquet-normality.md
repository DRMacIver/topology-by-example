---
name: 'Complete normality in Knaster–Kuratowski bouquets'
kind: transfer
operator: knaster-bouquet
clauses:
  - [~arg1.completely-normal, result.completely-normal]
  - [~result.completely-normal, arg1.completely-normal]
  - [~result.perfectly-normal, arg1.perfectly-normal]
status: lean
lean: TopologyByExample.KnasterDowkerBouquet.instCompletelyNormalSpace
lean_proof: "⟨fun _ ↦ inferInstance, fun h ↦ Classical.byContradiction fun hn ↦ TopologyByExample.KnasterDowkerBouquet.not_completelyNormalSpace_of_not hn h, fun h ↦ Classical.byContradiction fun hn ↦ TopologyByExample.KnasterDowkerBouquet.not_perfectlyNormalSpace_of_not hn h⟩"
---
## Statement

The [Knaster–Kuratowski bouquet](../operators/knaster-bouquet.md) is [completely normal](../properties/completely-normal.md)
exactly when its base is. If it is perfectly normal, so is the base.

## Proof

Both properties pass to the closed base. Conversely, suppose $X$ is
completely normal and let $E,F$ be separated sets in the bouquet.
Separate their traces on $X$ by disjoint open sets. Around each base point
of $E$ take a collar over the corresponding open set, small enough to
miss $F$, then halve its radius. Do the same for $F$ and use the same
halving procedure for the apex if it belongs to either set. Start with
all radii below $d(p,b)/2$, so these two unions of neighbourhoods are disjoint.

In each petal the closure of the neighbourhoods chosen for $E$ misses
$F$. Indeed, for a point of $F$ in that petal every halved collar
meeting the petal has radius at most half the distance of the point
from the foot, and similarly for an apex ball. The same holds with
$E,F$ reversed. In each metric petal separate the two traces by
disjoint open sets, deleting from each the relative closure of the
opposite neighbourhoods already chosen. Adding the resulting open
sets gives disjoint neighbourhoods of $E,F$. $\blacksquare$
