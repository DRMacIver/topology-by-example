---
name: The four-block order with private leaves and one closed point
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.PointedHigman.nonempty}
  - {condition: distinct-class-sizes, status: lean, lean: TopologyByExample.PointedHigman.distinct}
  - {condition: odd-class-sizes, status: lean, lean: TopologyByExample.PointedHigman.odd}
  - {condition: at-most-one-closed-point, status: lean, lean: TopologyByExample.PointedHigman.uniqueClosed}
lean:
  type: TopologyByExample.PointedHigman.Space
  module: TopologyByExample.Spaces.PointedHigman
forms:
  subject: the four-block order with private leaves and one closed point
---
## Definition

Reverse the order on the $161$ points defining the
[four-block complex](../higman-four-block-complex/index.md) and give
the resulting order $P$ its upper set topology. Let $B$ be its
[private extension](../../operators/private-extension.md), with
two isolated leaves above each original point.

Choose a minimal point of $P$. Label it $0$ and assign distinct
integers from $1$ through $482$ to the other points of $B$. For each point labelled
$i$ take $2i+1$ copies. Give the resulting set $Z$ the topology
induced by the map $q:Z\to B$ forgetting the copy index.

## Description

The space $B$ is $T_0$ since an open singleton distinguishes a leaf
from any other point and expanded upper sets distinguish original
points. Thus the fibres of $q$ are precisely the classes of
topologically indistinguishable points of $Z$. This
[semiregular](semiregular.md), [aspherical](aspherical.md) space has
just [one closed point](has-closed-point.md) and
[no isolated points](has-isolated-point.md).
