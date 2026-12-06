---
name: Uniform-height cones and Eberlein compactness
kind: transfer
operator: uniform-cone
rule: iff-all
property: eberlein-compact
status: lean
lean: TopologyByExample.CompactHausdorff.uniformCone_eberleinCompact_iff
---
## Statement

The [uniform-height cone](../operators/uniform-cone.md) $C_u(X)$ satisfies [Eberlein compactness](../properties/eberlein-compact.md) if and only if $X$ does.

## Proof

The copy $X \times \{1\}$ sits inside $C_u(X)$ as a closed subspace homeomorphic to $X$, giving the forward reflection, while the open cylinder $X \times (0, 1]$ and the first-countable apex $v$ transfer the property from $X$ to $C_u(X)$. $\blacksquare$
