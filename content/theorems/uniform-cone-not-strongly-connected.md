---
name: Uniform-height cones over nonempty spaces are not strongly connected
kind: transfer
operator: uniform-cone
clauses:
- - ~result.strongly-connected
conditions:
- arg1.nonempty
lean: TopologyByExample.UniformCone.not_stronglyConnectedSpace
status: lean
---
## Statement

The uniform-height cone over a nonempty space is
[not strongly connected](../properties/strongly-connected.md).

## Proof

Height is a continuous real-valued function on the cone. It has value zero at the apex and value one at each point of the height-one copy, so it is nonconstant. $\blacksquare$
