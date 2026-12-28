---
name: Small diagonals at the exceptional point of an almost discrete space
kind: implication
hypotheses: [almost-discrete, locally-lindelof, small-diagonal]
conclusion: locally-countable
status: lean
lean: TopologyByExample.SmallDiagonal.locallyCountable_of_almostDiscrete
---
## Statement

Every [almost discrete](../properties/almost-discrete.md),
[locally Lindelöf](../properties/locally-lindelof.md) space with a
[small diagonal](../properties/small-diagonal.md) is
[locally countable](../properties/locally-countable.md).

## Proof

Let $p$ be the unique nonisolated point. By the
[local Lindelöf criterion](almost-discrete-locally-lindelof-criterion.md)
there is a neighbourhood $S$ of $p$ such that $S\setminus U$ is countable
for each open neighbourhood $U$ of $p$. The family of points of $S$, each
taken once, therefore converges to $p$ along the cocountable filter.
The [convergence criterion](small-diagonal-cocountable-limits.md) makes
$S$ countable. At every other point use its singleton. $\blacksquare$
