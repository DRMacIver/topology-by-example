---
name: Uniform cones with lexicographic height are connected
kind: transfer
operator: pathless-cone
clauses:
  - [result.connected]
lean: instance
status: lean
---
## Statement

Every uniform cone with lexicographic height is connected.

## Proof

For each $x\in X$, the map from $K$ sending $0_K$ to the apex and every
$t>0_K$ to $(x,t)$ is continuous. Its image is connected because $K$ is
connected. These images all contain the apex and together cover the cone.
If $X$ is empty, the cone consists of its apex. $\blacksquare$
