---
value: false
status: lean
lean: TopologyByExample.CornerCube.not_arcConnectedSpace
---
Every path in the modified cube is continuous into the ordinary cube.
Indeed the [closed-set argument for self-maps](fixed-point-property.md)
applies with the unit interval as domain.

Suppose an arc $\gamma$ joined $o$ to $b$. Since $\gamma$ is an
embedding, some open neighbourhood $W$ of $o$ misses a nondegenerate
final segment of the arc. Some ordinary neighbourhood $A$ of $b$
meets the complement of $W$ in a countable set. By ordinary continuity
a shorter nondegenerate final segment lies in $A$. Its image would be
countable, contradicting injectivity. $\blacksquare$
