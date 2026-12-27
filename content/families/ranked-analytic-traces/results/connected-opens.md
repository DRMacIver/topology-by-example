---
name: 'Connected open sets'
order: 25
status: lean
lean: TopologyByExample.RankedTrace.connected_patch
---
## Statement

Every connected open set in $L(r)$ is ordinary open.

## Proof

The projection to the line is connected and therefore an interval.
A patch around a point meets both open rays ending there, since its
deletions are [nowhere dense](nowhere.md). Hence each point lies
in the interior of the projected interval. $\blacksquare$
