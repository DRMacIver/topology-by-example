---
name: Uniform-height cones preserve second countability
kind: transfer
operator: uniform-cone
rule: all-implies
property: second-countable
lean: TopologyByExample.UniformCone.secondCountableTopology
status: lean
---
## Statement

If $X$ is second countable, its uniform-height cone is second countable.

## Proof

Take a countable basis of $X\times(0,1]$. Its images in the cone, together with the strips of positive rational height, form a countable basis. Every neighbourhood of the apex contains one of these strips. $\blacksquare$
