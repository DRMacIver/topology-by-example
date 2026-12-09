---
name: Well-filtered core-compact spaces are locally compact
kind: implication
hypotheses: [well-filtered, core-compact]
conclusion: locally-compact
status: lean
lean: TopologyByExample.locallyCompactSpace_of_wellFiltered_of_coreCompact
---
## Statement

Every [well-filtered](../properties/well-filtered.md) [core-compact](../properties/core-compact.md) space is [locally compact](../properties/locally-compact.md).

## Proof

Let $X$ be well-filtered and core-compact, let $U \subseteq X$ be open, and let $x \in U$. Core-compactness supplies an open set $V_0 \ni x$ with $V_0 \ll U$, and repeated interpolation yields a descending sequence of open sets $U = W_0 \gg W_1 \gg W_2 \gg \dots$ with $V_0 \ll W_n$ for all $n$. By the well-filtered compactness theorem for way-below chains (the Lawson–Xi / Xu–Shen–Xi–Zhao argument), the intersection $K = \bigcap_n W_n$ is compact and saturated, and satisfies $x \in V_0 \subseteq K \subseteq U$. Thus $K$ is a compact neighbourhood of $x$ inside $U$. $\blacksquare$
