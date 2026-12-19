---
property: homeomorphism-fixed-point-property
value: true
when: [marked]
status: lean
lean: TopologyByExample.CWProducts.hfpp
lean_proof: "(TopologyByExample.CWProducts.hfpp m).mpr h_marked"
---
The factors of $Y$ are nontrivial and connected, so deleting a point from $Y$
leaves it connected. The same holds for the oscillating cylinder, whose dense
positive-height strip remains connected after deletion of a point. In a single
attachment the gluing point is either the unique cut point (for a cylinder)
or, for an arc with free end $w$, the unique endpoint of the half-open
arc $[v,w)$ of cut points.
Thus it is fixed. The remaining case is a rationally acyclic prism, which has the
[fixed-point property](fpp.md). $\blacksquare$
