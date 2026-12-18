---
name: A two-pole extension is separable iff the space is
kind: transfer
operator: two-pole-extension
rule: iff-all
property: separable
status: lean
lean: TopologyByExample.TwoPoleExtension.separableSpace_iff
---
## Statement

The [two-pole extension](../operators/two-pole-extension.md) $S(X)$ is
[separable](../properties/separable.md) if and only if $X$ is separable.

## Proof

*If $X$ is separable.* Let $D \subseteq X$ be countable and dense in $X$. Then
$D \cup \{p, q\}$ is countable and meets every nonempty open set of $S(X)$, since any
open set meeting $X$ meets $D$, and any other nonempty open set contains $p$ or $q$.

*If $S(X)$ is separable.* Let $D \subseteq S(X)$ be countable and dense in $S(X)$. Because
[$X$ is open in $S(X)$](two-pole-extension-open-embedding.md), every nonempty open set of
$X$ is open in $S(X)$ and therefore meets $D \cap X$. Hence $D \cap X$ is a countable
dense subset of $X$. $\blacksquare$
