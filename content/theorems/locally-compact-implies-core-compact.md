---
name: Locally compact spaces are core-compact
kind: implication
hypotheses: [locally-compact]
conclusion: core-compact
status: lean
lean: TopologyByExample.coreCompactSpace_of_locallyCompactSpace
---
## Statement

Every [locally compact](../properties/locally-compact.md) space is [core-compact](../properties/core-compact.md).

## Proof

Let $X$ be locally compact, $U \subseteq X$ open, and $x \in U$. Choose a compact neighbourhood $K \subseteq U$ of $x$ and an open set $V$ with $x \in V \subseteq K \subseteq U$. Any open cover of $U$ covers $K$, hence admits a finite subcover of $K$ and thus of $V$, so $V \ll U$. $\blacksquare$
