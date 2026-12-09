---
name: '$C$-spaces are locally compact'
kind: implication
hypotheses: [c-space]
conclusion: locally-compact
status: lean
lean: TopologyByExample.locallyCompactSpace_of_cSpace
---
## Statement

Every [$C$-space](../properties/c-space.md) is [locally compact](../properties/locally-compact.md).

## Proof

Let $X$ be a $C$-space, $x \in X$, and $N$ a neighbourhood of $x$, so $x \in U \subseteq N$ for some open set $U$. By definition of a $C$-space, there exists $y \in U$ with $x \in \operatorname{int}(\uparrow y)$. Since $U$ is open and $y \in U$, we have $\uparrow y \subseteq U \subseteq N$, and $\uparrow y$ is a compact neighbourhood of $x$. $\blacksquare$
