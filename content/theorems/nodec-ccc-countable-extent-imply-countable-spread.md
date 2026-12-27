---
name: 'Countable spread from countable extent and cellularity in nodec spaces'
kind: implication
hypotheses: [nodec, countable-chain-condition, countable-extent]
conclusion: countable-spread
status: lean
lean: TopologyByExample.Cardinals.countableSpread_of_nodec_ccc
---
## Statement

A [nodec](../properties/nodec.md) space with the
[countable chain condition](../properties/countable-chain-condition.md)
and [countable extent](../properties/countable-extent.md) has
[countable spread](../properties/countable-spread.md).

## Proof

Let $D$ be a discrete subset. For $x\in D$ write
$I_x=\operatorname{int}\overline{\{x\}}$. These open sets are
pairwise disjoint. Indeed, a common point of $I_x$ and $I_y$ forces
$y\in I_x$, since every open set meeting $\overline{\{y\}}$ contains
$y$. This gives $y\in\overline{\{x\}}$, impossible for distinct
members of $D$.

Only countably many $I_x$ are nonempty. The remaining points form
a discrete set of closed nonisolated points, since their singletons
are nowhere dense. The set is [closed](nodec-discrete-closed-points.md),
so countable extent makes it countable as well. $\blacksquare$
