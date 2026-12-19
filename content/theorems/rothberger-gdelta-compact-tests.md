---
name: Countable tightness in Rothberger $k_1$-spaces with countable pseudocharacter
kind: implication
hypotheses: [rothberger, gdelta-points, k1-space]
conclusion: countable-tightness
status: lean
lean: TopologyByExample.RothbergerCompact.tight
---
## Statement

Every [Rothberger](../properties/rothberger.md)
[$k_1$-space](../properties/k1-space.md) with
[$G_\delta$ points](../properties/gdelta-points.md) has
[countable tightness](../properties/countable-tightness.md).

## Proof

For $A\subseteq X$ let $B$ be the union of the closures of all
countable subsets of $A$. Every countable subset of $B$ has its closure
in $B$, since the union of countably many countable witnesses is countable.
For each compact $K\subseteq X$ the set $B\cap K$ is countable because
[$K$ is countable](rothberger-gdelta-compact-subsets.md). Thus its closure
in $K$ lies in $B\cap K$. The $k_1$ condition makes $B$ closed, and
$A\subseteq B\subseteq\overline A$ now gives $B=\overline A$.
$\blacksquare$
