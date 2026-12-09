---
name: Compact punctiform spaces are totally disconnected
kind: implication
hypotheses: [compact, punctiform]
conclusion: totally-disconnected
status: lean
lean: TopologyByExample.compact_punctiform_totallyDisconnected
---
## Statement

Every [compact](../properties/compact.md) [punctiform](../properties/punctiform.md) space is [totally disconnected](../properties/totally-disconnected.md).

## Proof

Let $S \subseteq X$ be any connected subset of a compact punctiform space $X$. Its closure $\overline{S}$ is closed in $X$, hence compact, and is also connected. By punctiformity, $\overline{S}$ has at most one point, so $S \subseteq \overline{S}$ has at most one point as well. $\blacksquare$
