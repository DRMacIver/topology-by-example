---
name: Scattered Noetherian spaces are finite
kind: implication
hypotheses: [noetherian, scattered]
conclusion: finite
status: lean
lean: TopologyByExample.NoetherianValues.finite_of_scattered
---
## Statement

Every [scattered](../properties/scattered.md) [Noetherian](../properties/noetherian.md) space is [finite](../properties/finite.md).

## Proof

Suppose $X$ is infinite. By the descending chain condition on closed sets, there is a minimal infinite closed subset $C$. Every open set meeting $C$ contains all but finitely many points of $C$, since its complement in $C$ is a proper closed subset of $C$.

Thus $C$ has no isolated point, contrary to scatteredness. $\blacksquare$
