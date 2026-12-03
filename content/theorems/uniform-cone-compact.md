---
name: Uniform-height cones over nonempty compact spaces are compact
kind: transfer
operator: uniform-cone
rule: all-implies
property: compact
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.UniformCone.compactSpace
---
## Statement

The [uniform-height cone](../operators/uniform-cone.md) over a nonempty compact space is compact.

## Proof

Define the cylinder collapse $q : X \times I \to C_u(X)$ by $q(x, 0) = v$ (the apex) and $q(x, t) = (x, t)$ for $t > 0$. This map is continuous: on the open set $X \times (0, 1]$ it is the inclusion of the open cylinder, and for any open neighbourhood $U$ of $v$ containing $\{v\} \cup (X \times (0, \varepsilon))$, its preimage $q^{-1}(U)$ contains the open set $X \times [0, \varepsilon)$ around $X \times \{0\}$.

Because $X$ is nonempty, choosing any $x_0 \in X$ gives $q(x_0, 0) = v$, so $q$ is surjective. As the continuous image of the compact product $X \times I$, the cone $C_u(X)$ is compact. $\blacksquare$
