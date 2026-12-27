---
name: When approximation through a dendroid gives a nullhomotopy
kind: general
concerns:
  properties: [compact, contractible]
status: lean
lean: TopologyByExample.Dendroids.nullhomotopic_of_nhds
---
## Statement

Suppose a continuous map $h:Y\to Z$ factors continuously through a
[dendroid](dendroid-endpoints-exist.md). If its homotopy class is
a neighbourhood of $h$ for the compact-open topology, $h$ is
nullhomotopic.

## Proof

The neighbourhood contains a
[nullhomotopic map](dendroid-factor-approximation.md). Concatenate
a homotopy to this map with its nullhomotopy. $\blacksquare$
