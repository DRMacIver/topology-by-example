---
name: 'The filter tree of the countable-closure filter on an uncountable second countable Hausdorff space does not have countable fan tightness'
kind: general
concerns: {properties: [countable-fan-tightness, second-countable]}
status: lean
lean: TopologyByExample.FilterTree.CountableClosure.not_fan
---
## Statement

Let $I$ be an uncountable
[second countable](../properties/second-countable.md)
[Hausdorff](../properties/t2.md) space. The
[filter tree](filter-tree-monotonically-normal.md) of the
[countable-closure filter](countable-closure-filter-anticompact.md) on $I$,
which consists of the sets whose complements have countable closure, does
not have [countable fan tightness](../properties/countable-fan-tightness.md).

## Proof

Since $I$ is uncountable and Lindelöf, some $z\in I$ has only
uncountable neighbourhoods. Otherwise a countable subcover by
countable neighbourhoods would make $I$ countable. Choose a
decreasing neighbourhood base $(U_n)$ at $z$. Each $U_n$ is uncountable
and therefore meets every filter member. For any finite $B_n\subseteq U_n$, the union
$\bigcup_n B_n$ has closure contained in $\{z\}\cup\bigcup_n B_n$.
Indeed, a point outside that set has a neighbourhood disjoint from
some $U_n$ by Hausdorffness. Removing the finitely many earlier
selections leaves a neighbourhood missing the entire union.
Thus the union has countable closure and its complement is in the
filter. The [finite selection test](filter-tree-fan-tightness.md)
fails. $\blacksquare$
