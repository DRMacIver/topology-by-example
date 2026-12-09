---
name: Locally compact locally connected Hausdorff spaces have a compact-open topological
  homeomorphism group
kind: implication
hypotheses:
- locally-compact
- locally-connected
- t2
conclusion: compact-open-homeo-group
status: lean
lean: TopologyByExample.HomeoGroups.locallyCompact_locallyConnected_t2_compactOpenHomeoGroup
---
## Statement

Every [locally compact](../properties/locally-compact.md), [locally connected](../properties/locally-connected.md) [Hausdorff](../properties/t2.md) space has a [compact-open topological homeomorphism group](../properties/compact-open-homeo-group.md).

## Proof

By Arens's theorem, composition is continuous in the compact-open topology on any locally compact space. For continuity of inversion at the identity relative to a subbasic set $M(K, U)$ with $K \subseteq U$, choose a precompact open $V$ with $K \subseteq V \subseteq \overline{V} \subseteq U$ and cover $K$ by finitely many open connected sets $C_1, \dots, C_m$ with compact closures inside $V$. Setting $K' = \bigcup_i \overline{C_i}$, any autohomeomorphism $h$ mapping $\partial V$ into $X \setminus K'$ and sending each chosen point $a_i \in C_i$ into $C_i$ forces each connected set $h^{-1}(C_i)$ to meet $V$ while avoiding $\partial V$, hence $h^{-1}(C_i) \subseteq V \subseteq U$ and $h^{-1}(K) \subseteq U$. $\blacksquare$
