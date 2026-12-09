---
name: Finite T0 spaces have a compact-open topological homeomorphism group
kind: implication
hypotheses:
- finite
- t0
conclusion: compact-open-homeo-group
status: lean
lean: TopologyByExample.HomeoGroups.finite_t0_compactOpenHomeoGroup
---
## Statement

Every [finite](../properties/finite.md) [$T_0$](../properties/t0.md) space has a [compact-open topological homeomorphism group](../properties/compact-open-homeo-group.md).

## Proof

In a finite $T_0$ space, specialisation is a finite partial order preserved by every autohomeomorphism. Every open set $U$ is an upper set, and the sets $\{f \in \operatorname{Homeo}(X) : f(x) \in U\}$ make the compact-open topology discrete on the finite group $\operatorname{Homeo}(X)$: any non-identity autohomeomorphism moves some maximal element of the set of moved points outside its principal upper set, separating it from the identity. $\blacksquare$
