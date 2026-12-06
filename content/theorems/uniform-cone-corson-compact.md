---
name: Uniform-height cones and Corson compactness
kind: transfer
operator: uniform-cone
rule: iff-all
property: corson-compact
status: lean
lean: TopologyByExample.CompactHausdorff.uniformCone_corsonCompact_iff
---
## Statement

The [uniform-height cone](../operators/uniform-cone.md) $C_u(X)$ satisfies [Corson compactness](../properties/corson-compact.md) if and only if $X$ does.

## Proof

The copy $X \times \{1\}$ sits inside $C_u(X)$ as a closed subspace homeomorphic to $X$, giving the forward reflection, while the open cylinder $X \times (0, 1]$ and the first-countable apex $v$ transfer the property from $X$ to $C_u(X)$. $\blacksquare$
