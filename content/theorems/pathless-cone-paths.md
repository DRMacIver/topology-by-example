---
name: Uniform cones with lexicographic height preserve total path disconnectedness
kind: transfer
operator: pathless-cone
rule: all-implies
property: totally-path-disconnected
lean: instance
status: lean
---
## Statement

If every path in $X$ is constant, every path in its uniform cone with
lexicographic height is constant.

## Proof

The height projection is continuous. Composing a path in the cone with height
gives a path in $K$, which is constant. A path at height zero is constantly the
apex. A path of positive constant height lies in a copy of $X$, so it too is
constant. $\blacksquare$
