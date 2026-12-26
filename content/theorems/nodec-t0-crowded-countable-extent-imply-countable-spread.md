---
name: 'Countable spread from countable extent in crowded $T_0$ nodec spaces'
kind: implication
hypotheses: [t0, nodec, ~has-isolated-point, countable-extent]
conclusion: countable-spread
status: lean
lean: TopologyByExample.Cardinals.countableSpread_of_nodec_t0
---
## Statement

A [$T_0$](../properties/t0.md) [nodec](../properties/nodec.md)
space with [countable extent](../properties/countable-extent.md)
and no [isolated points](../properties/has-isolated-point.md) has
[countable spread](../properties/countable-spread.md).

## Proof

For a discrete subset $D$, the sets
$I_x=\operatorname{int}\overline{\{x\}}$ indexed by $x\in D$ are
[pairwise disjoint](nodec-ccc-countable-extent-imply-countable-spread.md).
Each nonempty $I_x$ contains a point different from $x$, since $x$
is not isolated. Choose such a point in each nonempty $I_x$. The chosen
points are [closed and nonisolated](nodec-t0-strict-specialisations.md)
and form a discrete set, so their set is
[closed](nodec-discrete-closed-points.md) and hence countable.

The remaining $x$ have nowhere dense singletons and therefore are
closed and nonisolated. They too form a closed discrete set, hence
a countable one. $\blacksquare$
