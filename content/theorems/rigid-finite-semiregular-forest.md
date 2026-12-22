---
name: Rigidity of finite semiregular forests
kind: implication
hypotheses: [finite, t0, rigid, completely-normal, semiregular]
conclusion: discrete
status: lean
lean: TopologyByExample.FinitePoset.discrete_of_rigid
---
## Statement

A [rigid](../properties/rigid.md), [finite](../properties/finite.md),
[completely normal](../properties/completely-normal.md),
[semiregular](../properties/semiregular.md) [$T_0$](../properties/t0.md)
space is [discrete](../properties/discrete.md).

## Proof

Order the space so that open sets are upper sets. Suppose there
is a strict comparison. By finiteness we may choose $p$ maximal
among the nonmaximal points. All its strict successors are maximal.
For any such successor $q$ the strict predecessors of $q$ form
exactly $\downarrow p$. Indeed, complete normality makes them
[linearly ordered](finite-completely-normal-semiregular-cut-point.md),
and none can lie strictly between $p$ and $q$.

There are at least two such successors. Otherwise the closure of
the singleton $\{q\}$ would contain the open set $\uparrow p$,
so $\{q\}$ would be open but contain no regular open neighbourhood
of $q$. This contradicts semiregularity. Swapping two successors
now preserves the order, contradicting rigidity. Thus the order
is discrete. $\blacksquare$
