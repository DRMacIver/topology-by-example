---
value: true
status: lean
lean: TopologyByExample.BridgeProfiles.OrdinalSeed.completelyNormalSpace
---
## Proof

Prescribe values zero and one on two disjoint closed sets. Separate their traces by a
continuous real function on the starting space. Assign compatible values at the $a_n$.
Proceed in order of depth. In each bridge the prescribed values on $e$, the closed discrete set
of marked points, and the inverse images of the two closed sets agree on overlaps.
Their union is closed, so the Tietze extension theorem on the normal bridge supplies the
values on its children. The resulting function is continuous by the final topology.

For an open subspace $G$, take two disjoint sets closed in $G$. Their inverse images are
relatively closed in the corresponding open parts of the starting space and each bridge.
These parts are normal, since both the starting space and the bridge are hereditarily normal.
The same extension argument on these parts gives a separator continuous on $G$ by the final
topology and openness of $G$. Thus every open subspace is normal, giving hereditary normality.
$\blacksquare$
