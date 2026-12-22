---
name: '$\alpha_{1}$'
role: secondary
cross_ids:
  pi-base: P000210
lean: TopologyByExample.Alpha.Space .one X
lean_invariant: TopologyByExample.Alpha.space_iff
forms:
  adjective: '$\alpha_{1}$'
  predicate: 'is $\alpha_{1}$'
  negation: 'is not $\alpha_{1}$'
  plural: 'are $\alpha_{1}$'
  plural_negation: 'are not $\alpha_{1}$'
---
## Definition

A countably infinite set *converges* to $x$ if every neighbourhood of
$x$ contains all but finitely many points of the set.

A space has property **$\alpha_{1}$** if, for every point $x$ and every sequence
$(S_n)_{n\in\mathbb N}$ of countably infinite sets converging
to $x$, there is a countably infinite set $A \subseteq \bigcup_n S_n$
converging to $x$ such that $S_n \setminus A$ is finite for every $n$.

## Motivation

Property $\alpha_1$ is the strongest of Arhangel'skii's sheaf amalgamation properties, sitting above [$\alpha_{1.5}$](alpha-1-5.md), [$\alpha_2$](alpha-2.md), [$\alpha_3$](alpha-3.md), and [$\alpha_4$](alpha-4.md). It captures the ability to diagonalise a countable family of convergent sequences while retaining all but finitely many points from every sequence, a feature enjoyed by every [first countable](first-countable.md) space. The property is especially important in the study of [Fréchet–Urysohn](frechet-urysohn.md) spaces and their products, where $\alpha_1$ spaces behave much like first countable spaces.
