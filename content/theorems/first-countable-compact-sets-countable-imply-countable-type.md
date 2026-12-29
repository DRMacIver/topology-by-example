---
name: Countable compact subsets and first countability give countable type
kind: implication
hypotheses: [first-countable, compact-sets-countable]
conclusion: countable-type
status: lean
lean: TopologyByExample.CompactSetsCountable.countableType
---
## Statement

A [first countable](../properties/first-countable.md) space in which
[every compact subset is countable](../properties/compact-sets-countable.md)
is of [countable type](../properties/countable-type.md).

## Proof

Let $K$ be compact. For each $x\in K$ choose a countable base of open
neighbourhoods at $x$. Their union over the points of $K$ is a countable
family $\mathcal B$ since $K$ is countable.

For every finite subfamily of $\mathcal B$ covering $K$, take its union,
including the empty union if $K$ is empty. There are only countably
many. Given an open set $U$ containing $K$, cover $K$ by members of
$\mathcal B$ contained in $U$ and pass to a finite subcover. Its union
lies in $U$. Thus $K$ itself has countable character. $\blacksquare$
