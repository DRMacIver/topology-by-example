---
name: Sober core-compact spaces are locally compact
kind: implication
hypotheses: [sober, core-compact]
conclusion: locally-compact
status: lean
lean: TopologyByExample.locallyCompactSpace_of_sober_of_coreCompact
---
## Statement

Every [sober](../properties/sober.md) [core-compact](../properties/core-compact.md) space is [locally compact](../properties/locally-compact.md).

## Proof

Let $X$ be sober and core-compact, $U \subseteq X$ open, and $x \in U$. Core-compactness gives an open set $V_0 \ni x$ with $V_0 \ll U$. By interpolation of the way-below relation in a core-compact space (covering $U$ by open sets $A$ admitting an intermediate $A \ll B \ll U$ and taking a finite union of the sets $B$), recursively construct open sets $W_0 = U \gg W_1 \gg W_2 \gg \dots$ with $V_0 \ll W_n$ for all $n$. Then $\mathcal{F} = \{W \text{ open} : \exists n,\; W_n \subseteq W\}$ is a Scott-open filter of open sets. By sobriety (the Hofmann–Mislove compactness argument via Zorn's lemma on open sets outside $\mathcal{F}$), $K = \bigcap \mathcal{F}$ is compact, and $x \in V_0 \subseteq K \subseteq U$, so $K$ is a compact neighbourhood of $x$ inside $U$. $\blacksquare$
