---
name: $C$-spaces are $LC$
kind: implication
hypotheses: [c-space]
conclusion: lc
status: lean
lean: TopologyByExample.LocalHomotopy.lc_of_cSpace
---
## Statement

Every [$C$-space](../properties/c-space.md) is [$LC$](../properties/lc.md).

## Proof

Let $U$ be a neighbourhood of $x$ in a $C$-space. Choose an open set
$V$ with $x\in V\subseteq U$. There is a $y\in V$ with
$x\in\operatorname{int}(\uparrow y)$. Every open set containing $y$
contains $\uparrow y$, so $\uparrow y\subseteq V$ and $y$ is a focal
point of $\uparrow y$. Thus $\uparrow y$ is a
[contractible](has-focal-point-implies-contractible.md) neighbourhood
of $x$ inside $U$. Composing a contraction with the inclusion gives
a nullhomotopy in $U$. $\blacksquare$
