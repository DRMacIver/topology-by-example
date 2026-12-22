---
name: $C$-spaces are weakly locally contractible
kind: implication
hypotheses: [c-space]
conclusion: weakly-locally-contractible
status: lean
lean: TopologyByExample.LocalHomotopy.weak_of_cSpace
---
## Statement

Every [$C$-space](../properties/c-space.md) is
[weakly locally contractible](../properties/weakly-locally-contractible.md).

## Proof

At each point $x$ of a $C$-space $X$, take $y\in X$ such that
$x\in\operatorname{int}(\uparrow y)$. The principal upper set $\uparrow y$
is a neighbourhood of $x$. It is
[contractible](has-focal-point-implies-contractible.md) because $y$ is a
focal point of this subspace. Indeed, every open set in $X$ containing
$y$ contains $\uparrow y$. $\blacksquare$
