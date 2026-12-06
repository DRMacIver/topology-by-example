---
name: Uniform-height cone is hereditarily separable iff the base is
kind: transfer
operator: uniform-cone
rule: iff-all
property: hereditarily-separable
status: lean
lean: TopologyByExample.CompactHausdorff.uniformCone_hereditarilySeparable_iff
---
## Statement

The [uniform-height cone](../operators/uniform-cone.md) $C_u(X)$ is [hereditarily separable](../properties/hereditarily-separable.md) if and only if $X$ is hereditarily separable.

## Proof

Because $X$ embeds into $C_u(X)$, hereditary separability reflects to $X$. Conversely, if $X$ is hereditarily separable then $X \times [0, 1]$ is hereditarily separable because $[0, 1]$ is second countable, and $C_u(X)$ is a continuous image of $X \times [0, 1]$. $\blacksquare$
