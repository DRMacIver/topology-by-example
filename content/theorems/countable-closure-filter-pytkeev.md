---
name: 'The filter tree of the countable-closure filter on a second countable $T_1$ space has the Pytkeev property'
kind: general
concerns: {properties: [pytkeev, second-countable]}
status: lean
lean: TopologyByExample.FilterTree.CountableClosure.pytkeev
---
## Statement

Let $I$ be a [second countable](../properties/second-countable.md)
[$T_1$](../properties/t1.md) space. The
[filter tree](filter-tree-monotonically-normal.md) of the
[countable-closure filter](countable-closure-filter-anticompact.md) on $I$,
which consists of the sets whose complements have countable closure, has the
[Pytkeev property](../properties/pytkeev.md).

## Proof

Write $C(t)$ for the set of all words beginning with $t$.
Take $s\in\overline E\setminus E$ and let $K$ consist of labels $a$
with $C(sa)\cap E\ne\varnothing$. Then $\overline K$ is uncountable,
since otherwise the star omitting $K$ misses $E$. For each $a\in K$
choose one point of $C(sa)\cap E$.

Fix a countable base of $I$. For each basic open set $B$ with
$K\cap B$ infinite, take the chosen points indexed by $K\cap B$.
This gives countably many infinite subsets of $E$. For a star at
$s$, let $F$ be the countable closure of its omitted labels.
Some basic open $B$ disjoint from $F$ has infinite trace on $K$.
Indeed, if all such traces were finite they would be closed in
$I$, so each such $B$ would meet $\overline K$ only in $K\cap B$.
Countably many such $B$ cover $I\setminus F$, contradicting the
uncountability of $\overline K$. This $B$ gives an infinite subset
of $E$ inside the star, as required. $\blacksquare$
