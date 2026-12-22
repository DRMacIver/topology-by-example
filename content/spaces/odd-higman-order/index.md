---
name: The four-block order with private leaves and no closed points
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.OddHigman.nonempty}
  - {condition: distinct-class-sizes, status: lean, lean: TopologyByExample.OddHigman.distinct}
  - {condition: odd-class-sizes, status: lean, lean: TopologyByExample.OddHigman.odd}
lean:
  type: TopologyByExample.OddHigman.Space
  module: TopologyByExample.Spaces.OddHigman
forms:
  subject: the four-block order with private leaves and no closed points
---
## Definition

Use the [private extension of the opposite four-block order](../pointed-higman-order/index.md)
$B$ with the same distinct nonnegative integer labels. Take $2i+3$
copies of each point labelled $i$, and give their union the topology
induced by the projection onto $B$.

## Description

The classes of topologically indistinguishable points are exactly
the fibres, since $B$ is $T_0$. Their sizes are odd and pairwise
distinct. This [semiregular](semiregular.md) space has
[no closed point](has-closed-point.md) and is
[homotopy equivalent](aspherical.md) to the model with one closed point.
