---
name: Uniform-height cones and containing a copy of βℕ
kind: transfer
operator: uniform-cone
rule: iff-all
property: contains-beta-nat
status: lean
lean: TopologyByExample.CompactHausdorff.uniformCone_containsBetaNat_iff
---
## Statement

The [uniform-height cone](../operators/uniform-cone.md) $C_u(X)$ satisfies [containing a copy of βℕ](../properties/contains-beta-nat.md) if and only if $X$ does.

## Proof

The copy $X \times \{1\}$ sits inside $C_u(X)$ as a closed subspace homeomorphic to $X$, giving the forward reflection, while the open cylinder $X \times (0, 1]$ and the first-countable apex $v$ transfer the property from $X$ to $C_u(X)$. $\blacksquare$
