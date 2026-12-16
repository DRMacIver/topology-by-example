---
name: 'Ultrametrizable spaces are ultraparacompact'
kind: implication
hypotheses: [ultrametrizable]
conclusion: ultraparacompact
status: lean
lean: TopologyByExample.UltrametrizableSpace.ultraparacompact
---
## Statement

Every [ultrametrizable](../properties/ultrametrizable.md) space is
[ultraparacompact](../properties/ultraparacompact.md).

## Proof

Given an open cover and a compatible ultrametric, let $B_n(x)$ be the
open ball of radius $1/(n+1)$ about $x$. At each $x$ take the first
$B_n(x)$ contained in some member of the cover.

Suppose two chosen balls $B_n(x)$ and $B_m(y)$ meet, with $n\le m$.
Then $B_n(x)$ meets $B_n(y)$. These two balls are equal by the strong
triangle inequality, so $B_n(y)$ already lies in a member of the cover.
Minimality forces $m=n$. Thus the distinct chosen balls form a disjoint
open refinement. $\blacksquare$
