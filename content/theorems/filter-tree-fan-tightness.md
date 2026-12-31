---
name: 'A filter tree has countable fan tightness exactly when the filter admits finite selections from positive sets'
kind: general
concerns: {properties: [countable-fan-tightness, countable-tightness]}
status: lean
lean: TopologyByExample.FilterTree.fan_iff
---
## Statement

Call a subset of the alphabet **positive** if it meets every
filter member. The [filter tree](filter-tree-monotonically-normal.md)
has [countable fan tightness](../properties/countable-fan-tightness.md)
if and only if for every sequence of positive sets $A_n$ there
are finite $B_n\subseteq A_n$ with $\bigcup_n B_n$ positive.

## Proof

Apply countable fan tightness at the root to the sets of children
labelled by $A_n$. The root belongs to the closure of a set of
children precisely when their labels form a positive set, yielding
the required finite selections.

Conversely suppose $s\in\bigcap_n\overline{E_n}$. If $s$ belongs
to any $E_n$, selecting it there suffices. Otherwise let $A_n$ be
the labels of child cones at $s$ meeting $E_n$. Each $A_n$ is
positive by the star base. Take finite $B_n\subseteq A_n$ with
positive union. For each label in $B_n$ select one point of
$E_n$ in the corresponding child cone. Every basic star at $s$
then meets the union of the selections. $\blacksquare$
