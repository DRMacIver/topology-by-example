---
name: 'Local simple connectivity in plane sets filling Jordan curves'
kind: general
concerns: {properties: [locally-path-connected, locally-simply-connected]}
status: lean
lean: TopologyByExample.FillsJordanCurves.localSimple_iff
---
## Statement

In a plane set $S$ [filling its Jordan curves](jordan-filling-retract.md),
local simple connectivity is equivalent to local path connectedness.

## Proof

A simply connected neighbourhood is path connected. For the converse,
intersect $S$ with an open disc. This intersection still fills its
Jordan curves, because the interior of a Jordan curve lies in its
convex hull. The property passes to every path component, since
a Jordan curve and its inside together form a closed topological disc.

Thus each path component of a relative open ball has
[trivial fundamental group](jordan-filling-homotopy.md) and is
simply connected. Under local path connectedness these components
are open. Taking balls of arbitrarily small radius gives the
required basis. $\blacksquare$
