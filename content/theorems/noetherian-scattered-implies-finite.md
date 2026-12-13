---
name: Every Noetherian scattered space is finite
kind: implication
hypotheses: [noetherian, scattered]
conclusion: finite
status: lean
lean: TopologyByExample.SampleTrivialResolutions.finite_of_noetherian_scattered
---
## Statement

Every [Noetherian](../properties/noetherian.md) [scattered](../properties/scattered.md) space is [finite](../properties/finite.md).

## Proof

Suppose toward a contradiction that $X$ is infinite. By Noetherianity, choose a minimal infinite closed subset $K \subseteq X$. Since $X$ is scattered, $K$ has an isolated point $x \in K$, witnessed by an open set $V$ with $V \cap K = \{x\}$. Then $K \setminus V = K \setminus \{x\}$ is a proper closed subset of $K$ that is still infinite, contradicting the minimality of $K$. $\blacksquare$
