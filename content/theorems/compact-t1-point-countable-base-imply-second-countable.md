---
name: 'Compact T₁ spaces with a point-countable base are second countable'
kind: implication
hypotheses: [compact, t1, point-countable-base]
conclusion: second-countable
status: lean
lean: TopologyByExample.HasPointCountableBase.secondCountable_of_compact
---
## Statement

If $X$ is [compact](../properties/compact.md) and
[$T_1$](../properties/t1.md) and has a
[point-countable base](../properties/point-countable-base.md), then
$X$ is [second countable](../properties/second-countable.md).

## Proof

Take a point-countable base $\mathcal B$. For each nonempty $U\in\mathcal B$
fix $x\in U$. The basic open sets missing $x$ cover $X\setminus U$ by
the $T_1$ property. This complement is compact, so finitely many suffice.
Adding $U$ gives a finite cover of $X$ in which $U$ is indispensable.
For any fixed finite bound on the cover size there are
[only countably many such members](point-countable-indispensable-members.md).
Taking the union over all bounds shows that $\mathcal B$ is countable. $\blacksquare$
