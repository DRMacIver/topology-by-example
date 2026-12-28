---
name: Countably compact Q-spaces are countable
kind: implication
hypotheses: [countably-compact, every-subset-gdelta]
conclusion: countable
status: lean
lean: TopologyByExample.EverySubsetGDelta.countable_of_countablyCompact
---
## Statement

Every [countably compact](../properties/countably-compact.md)
[Q-space](../properties/every-subset-gdelta.md) is [countable](../properties/countable.md).

## Proof

Suppose $X$ were uncountable. Any uncountable closed subset $F$ of $X$
can be partitioned into two sets of the same cardinality as $F$.
Both pieces are $F_\sigma$, since their complements are $G_\delta$.
In each piece at least one closed set in such a decomposition must be
uncountable. Thus $F$ contains two disjoint uncountable closed subsets.

Starting at $X$, repeat the construction inside every set produced.
This gives a binary tree of nonempty closed sets, each containing its
two disjoint children. Branches that diverge have disjoint intersections.
But [Q-spaces are $\Delta$-spaces](every-subset-gdelta-implies-delta-set-space.md),
so countable compactness [rules out this tree](delta-set-space-no-binary-tree.md).
$\blacksquare$
