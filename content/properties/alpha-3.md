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
