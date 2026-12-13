---
name: Noetherian spaces with unique sequential limits are finite
kind: implication
hypotheses: [noetherian, unique-sequential-limits]
conclusion: finite
status: lean
lean: TopologyByExample.NoetherianValues.finite
---
## Statement

Every [Noetherian](../properties/noetherian.md) space with [unique sequential limits](../properties/unique-sequential-limits.md) is [finite](../properties/finite.md).

## Proof

Suppose $X$ is infinite. By the descending chain condition on closed sets, there is a minimal infinite closed subset $C$. Every open set meeting $C$ contains all but finitely many points of $C$, since its complement in $C$ is a proper closed subset of $C$.

Choose a sequence of distinct points in $C$. Each neighbourhood of each point of $C$ contains all but finitely many terms, so every point of $C$ is a limit of this sequence. This contradicts uniqueness. $\blacksquare$
