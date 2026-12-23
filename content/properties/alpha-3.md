---
name: '$\alpha_{3}$'
role: secondary
cross_ids:
  pi-base: P000213
lean: TopologyByExample.Alpha.Space .three X
lean_invariant: TopologyByExample.Alpha.space_iff
forms:
  adjective: '$\alpha_{3}$'
  predicate: 'is $\alpha_{3}$'
  negation: 'is not $\alpha_{3}$'
  plural: 'are $\alpha_{3}$'
  plural_negation: 'are not $\alpha_{3}$'
---
## Definition

A countably infinite set *converges* to $x$ if every neighbourhood of
$x$ contains all but finitely many points of the set.

A space has property **$\alpha_{3}$** if, for every point $x$ and every sequence
$(S_n)_{n\in\mathbb N}$ of countably infinite sets converging
to $x$, there is a countably infinite set $A \subseteq \bigcup_n S_n$
converging to $x$ such that $S_n \cap A$ is infinite for infinitely many $n$.

## Motivation

Property $\alpha_3$ relaxes [$\alpha_2$](../theorems/alpha-2-implies-alpha-3.md): the single convergent sequence need only meet infinitely many of the given sequences, rather than all of them, in an infinite set. It still implies [$\alpha_4$](../theorems/alpha-3-implies-alpha-4.md), where a nonempty intersection is enough. Neither implication reverses: the [tree of increasing words](../spaces/increasing-word-tree/index.md) has $\alpha_3$ but not $\alpha_2$, and the [space of a labelled almost-disjoint family](../spaces/labelled-almost-disjoint-space/index.md) has $\alpha_4$ but not $\alpha_3$.
