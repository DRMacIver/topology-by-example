---
name: '$B$-spaces are $C$-spaces'
kind: implication
hypotheses: [b-space]
conclusion: c-space
status: lean
lean: TopologyByExample.cSpace_of_bSpace
---
## Statement

Every [$B$-space](../properties/b-space.md) is a [$C$-space](../properties/c-space.md).

## Proof

Let $X$ be a $B$-space, $U \subseteq X$ open, and $x \in U$. There exists $y \in U$ such that $\uparrow y$ is open and $x \in \uparrow y$. Since $\uparrow y$ is open, $x \in \uparrow y = \operatorname{int}(\uparrow y)$. $\blacksquare$
