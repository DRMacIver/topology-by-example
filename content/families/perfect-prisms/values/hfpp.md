---
property: homeomorphism-fixed-point-property
value: true
when: [single]
status: lean
lean: TopologyByExample.CWPerfect.hfpp
lean_proof: "(TopologyByExample.CWPerfect.hfpp odd torsion o hf).mpr h_single"
---
The prism $P$ has no cut points. After removing $(z,t)$ the
horizontal slices at heights other than $t$ and the vertical intervals
over points other than $z$ cover the complement. Each horizontal
slice meets every such vertical interval. Both collections are nonempty
and their members are [connected](connected.md).

The [oscillating cylinder](../../../spaces/oscillating-cylinder/index.md)
also has no cut points. Its positive-height part is a rectangle
$I\times(0,1]$, still path connected after deleting any one point.
It remains dense in the complement, since the map to the base is
surjective. Thus with one cylinder the gluing point is the unique
cut point.

With an arc the cut points are precisely the points of the arc
other than its free end. The gluing point is the unique point of
this half-open interval whose deletion leaves the interval connected.
In both cases every homeomorphism preserves the set of cut points
and hence fixes the gluing point. $\blacksquare$
