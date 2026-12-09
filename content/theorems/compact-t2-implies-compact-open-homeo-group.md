---
name: Compact Hausdorff spaces have a compact-open topological homeomorphism group
kind: implication
hypotheses:
- compact
- t2
conclusion: compact-open-homeo-group
status: lean
lean: TopologyByExample.HomeoGroups.compact_t2_compactOpenHomeoGroup
---
## Statement

Every [compact](../properties/compact.md) [Hausdorff](../properties/t2.md) space has a [compact-open topological homeomorphism group](../properties/compact-open-homeo-group.md).

## Proof

Since $X$ is locally compact Hausdorff, composition of continuous self-maps is jointly continuous in the compact-open topology. For inversion, if $K \subseteq X$ is compact and $U \subseteq X$ is open with $h^{-1}(K) \subseteq U$, then $X \setminus U$ is compact and $X \setminus K$ is open, and $f^{-1}(K) \subseteq U$ holds if and only if $f(X \setminus U) \subseteq X \setminus K$, so the preimage of every subbasic open set under inversion is again subbasic open. $\blacksquare$
