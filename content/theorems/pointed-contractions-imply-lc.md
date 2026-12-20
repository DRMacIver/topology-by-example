---
name: Pointed contractions at every point imply $LC$
kind: implication
hypotheses: [pointed-contractions]
conclusion: lc
status: lean
lean: TopologyByExample.PointedContractions.lc
---
## Statement

A space admitting [pointed contractions at every point](../properties/pointed-contractions.md)
is [$LC$](../properties/lc.md).

## Proof

Let $U$ be a neighbourhood of $x$. Choose a contraction
$H\colon [0,1]\times X\to X$ fixing $x$. The inverse image of
$\operatorname{int} U$ contains $[0,1]\times\{x\}$. Each $(t,x)$
therefore lies in an open rectangle $A_t\times V_t$ mapped into $U$.

By compactness finitely many $A_t$ cover $[0,1]$. Let $V$ be the
intersection of the corresponding $V_t$. Then $V$ is an open
neighbourhood of $x$ and $H([0,1]\times V)\subseteq U$. At time zero
this gives $V\subseteq U$, and the restriction of $H$ contracts
$V$ to $x$ inside $U$. $\blacksquare$
