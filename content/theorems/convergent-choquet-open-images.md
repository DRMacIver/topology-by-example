---
name: Convergent strategies on open images
kind: general
status: lean
lean: TopologyByExample.ConvergentlyStronglyChoquetSpace.openImage
concerns:
  properties: [convergently-strongly-choquet]
---
## Statement

A continuous open surjection preserves the property of being [convergently strongly Choquet](../properties/convergently-strongly-choquet.md).

## Proof

Lift each point marked in the image to a point in the preceding open reply upstairs, using the whole domain initially. Intersect the inverse image of the marked open set with that reply and play the resulting move upstairs. Return the open image of the strategy’s answer. This makes the next lift possible. The image of the limit belongs to every marked set. Each neighbourhood of the image pulls back to a neighbourhood of the limit, so it contains the image of some reply and hence the next move. $\blacksquare$
