---
name: 'Countably compact $\Delta$-spaces with $G_\delta$ closed sets are countable'
kind: implication
hypotheses: [countably-compact, delta-set-space, gdelta-space]
conclusion: countable
status: lean
lean: TopologyByExample.DeltaSetSpace.countable_of_gdelta
---
## Statement

Every [countably compact](../properties/countably-compact.md)
[$\Delta$-space](../properties/delta-set-space.md) that is also a
[$G_\delta$ space](../properties/gdelta-space.md) is
[countable](../properties/countable.md).

## Proof

We show that any uncountable closed set $F$ contains two disjoint
uncountable closed sets. Choose a map $f:X\to\mathbb N$ whose
restriction to $F$ has every fibre uncountable. This is possible
since $F$ has the same cardinality as $\mathbb N\times F$.

The $\Delta$ property gives a
[majorant $g$ with closed sublevel sets](delta-set-space-majorants.md).
The sets $F\cap\{g\le n\}$ cover $F$, so for some $n$ the set
$A=F\cap\{g\le n\}$ is uncountable. The set $F\setminus A$ contains
$F\cap\{f=n+1\}$ and is therefore uncountable too. Since $A$ is
$G_\delta$, the set $F\setminus A$ is a countable union of closed
sets, at least one of which is uncountable. This gives the second
closed set.

If $X$ were uncountable, starting from $X$ we could repeat this
splitting at every node of a binary tree of uncountable closed
sets. The intersections along distinct branches would be disjoint,
contrary to the [binary tree obstruction](delta-set-space-no-binary-tree.md).
$\blacksquare$
