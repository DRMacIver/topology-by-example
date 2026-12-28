---
name: Infinite Cantor cubes contain Cantor sets
kind: general
concerns: {properties: [contains-cantor-set]}
status: lean
lean: TopologyByExample.ContainsCantorSet.boolPower
---
## Statement

For any infinite set $I$, the cube $\{0,1\}^I$
[contains a Cantor set](../properties/contains-cantor-set.md).

## Proof

Choose a surjection $p\colon I\to\mathbb N$. The map
$x\mapsto x\circ p$ from $\{0,1\}^{\mathbb N}$ into the cube is
injective by surjectivity of $p$ and continuous coordinatewise.
It is an embedding since its domain is compact and the cube is Hausdorff.
$\blacksquare$
