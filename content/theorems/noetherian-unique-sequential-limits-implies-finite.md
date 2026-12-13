---
name: Every Noetherian space with unique sequential limits is finite
kind: implication
hypotheses: [noetherian, unique-sequential-limits]
conclusion: finite
status: lean
lean: TopologyByExample.SampleTrivialResolutions.finite_of_noetherian_uniqueSequentialLimits
---
## Statement

Every [Noetherian](../properties/noetherian.md) space with [unique sequential limits](../properties/unique-sequential-limits.md) is [finite](../properties/finite.md).

## Proof

Suppose toward a contradiction that $X$ is infinite. By the descending chain condition on closed sets in a Noetherian space, choose a minimal infinite closed subset $K \subseteq X$. Every proper closed subset of $K$ is finite. Pick an injective sequence $(x_n)$ in $K$. For any $y \in K$ and any open neighbourhood $U$ of $y$, $K \setminus U$ is a proper closed subset of $K$, hence finite, so $x_n \in U$ for all sufficiently large $n$. Thus $(x_n)$ converges to every point of $K$, contradicting unique sequential limits since $K$ contains at least two distinct points. $\blacksquare$
