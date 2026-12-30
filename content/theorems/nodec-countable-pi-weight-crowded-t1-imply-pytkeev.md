---
name: 'Crowded nodec spaces of countable π-weight are Pytkeev under T₁'
kind: implication
hypotheses: [t1, nodec, ~has-isolated-point, countable-pi-weight]
conclusion: pytkeev
status: lean
lean: TopologyByExample.RigidTraces.crowded_weight
---
## Statement

Every [$T_1$](../properties/t1.md) [nodec](../properties/nodec.md)
space of [countable π-weight](../properties/countable-pi-weight.md)
without [isolated points](../properties/has-isolated-point.md) has
the [Pytkeev property](../properties/pytkeev.md).

## Proof

Let $x\in\overline A\setminus A$ and put
$W=\operatorname{int}\overline A$. The set $A\setminus W$ lies in
the boundary of the closed set $\overline A$. It is nowhere dense
and therefore closed. It misses $x$, so $x\in\overline W$.

For each member $B$ of a countable π-base lying inside $W$, take
$A\cap B$. This set is dense in $B$. If it were finite, it would
be closed and hence equal to $B$. A nonempty finite open set in a
$T_1$ space contains an isolated point. Thus every piece is infinite.

Every open neighbourhood of $x$ meets $W$ in a nonempty open set
and therefore contains one of these pieces. $\blacksquare$
