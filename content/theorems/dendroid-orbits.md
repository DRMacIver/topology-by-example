---
name: A dendroid has a homeomorphism orbit with empty interior
kind: general
concerns:
  properties: [open-orbits, homogeneous, arc-connected]
status: lean
lean: TopologyByExample.Dendroids.not_openOrbits
---
## Statement

Every [dendroid](dendroid-endpoints-exist.md) has a homeomorphism
orbit that is not open.

## Proof

Choose an endpoint. Its orbit consists entirely of endpoints by the
[two-branch characterization](dendroid-endpoints-branches.md).
Since the [non-endpoints are dense](dendroid-nonendpoints.md), this
orbit has empty interior. $\blacksquare$
