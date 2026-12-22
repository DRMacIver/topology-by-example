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

Property $\alpha_3$ lies between [$\alpha_2$](alpha-2.md) and [$\alpha_4$](alpha-4.md) in Arhangel'skii's sheaf amalgamation hierarchy. Instead of requiring the diagonal sequence to meet every sequence in the family infinitely often, it asks only for infinitely many of them to be met infinitely often, which is strong enough to rule out certain fan-like convergence obstructions while remaining strictly weaker than $\alpha_2$. Comparing $\alpha_3$ with $\alpha_2$ and $\alpha_4$ refines the classification of [Fréchet–Urysohn](frechet-urysohn.md) and [sequential](sequential.md) spaces.
