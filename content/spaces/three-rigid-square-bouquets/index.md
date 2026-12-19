---
name: Sum of three metric bouquets of rigid squares
construction:
  operator: sum
  args: [rigid-square-bouquet, two-rigid-square-bouquets]
lean:
  type: >-
    TopologyByExample.RigidSquareBouquet.Space ⊕
    (TopologyByExample.RigidSquareBouquet.Space ⊕ TopologyByExample.RigidSquareBouquet.Space)
  module: TopologyByExample.Spaces.HomeomorphismGroupSpaces
forms:
  subject: the sum of three metric bouquets of rigid squares
---
## Definition

Take the disjoint sum of three copies of the
[metric bouquet of rigid squares](../rigid-square-bouquet/index.md).
