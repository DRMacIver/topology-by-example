---
name: Uniform-height cones and cardinality at most continuum
kind: transfer
operator: uniform-cone
rule: iff-all
property: cardinality-at-most-c
status: lean
lean: TopologyByExample.CompactHausdorff.uniformCone_cardinalityAtMostContinuum_iff
---
## Statement

The [uniform-height cone](../operators/uniform-cone.md) $C_u(X)$ satisfies [cardinality at most continuum](../properties/cardinality-at-most-c.md) if and only if $X$ does.

## Proof

The copy $X \times \{1\}$ sits inside $C_u(X)$ as a closed subspace homeomorphic to $X$, giving the forward reflection, while the open cylinder $X \times (0, 1]$ and the first-countable apex $v$ transfer the property from $X$ to $C_u(X)$. $\blacksquare$
