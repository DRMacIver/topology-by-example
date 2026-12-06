---
name: Uniform-height cones over dyadic compacta are dyadic
kind: transfer
operator: uniform-cone
rule: all-implies
property: dyadic
status: lean
lean: TopologyByExample.CompactHausdorff.uniformCone_dyadic
---
## Statement

If $X$ is a [dyadic](../properties/dyadic.md) compactum, then its [uniform-height cone](../operators/uniform-cone.md) $C_u(X)$ is dyadic.

## Proof

When $X$ is empty, $C_u(X)$ is a singleton and trivially dyadic. Otherwise $C_u(X)$ is a continuous Hausdorff image of $X \times [0, 1]$, which is itself a continuous image of a product of two Cantor cubes and hence of a single Cantor cube. $\blacksquare$
