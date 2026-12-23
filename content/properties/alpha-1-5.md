---
name: '$\alpha_{1.5}$'
role: secondary
cross_ids:
  pi-base: P000211
lean: TopologyByExample.Alpha.Space .half X
lean_invariant: TopologyByExample.Alpha.space_iff
forms:
  adjective: '$\alpha_{1.5}$'
  predicate: 'is $\alpha_{1.5}$'
  negation: 'is not $\alpha_{1.5}$'
  plural: 'are $\alpha_{1.5}$'
  plural_negation: 'are not $\alpha_{1.5}$'
---
## Definition

A countably infinite set *converges* to $x$ if every neighbourhood of
$x$ contains all but finitely many points of the set.

A space has property **$\alpha_{1.5}$** if, for every point $x$ and every sequence
$(S_n)_{n\in\mathbb N}$ of pairwise disjoint countably infinite sets converging
to $x$, there is a countably infinite set $A \subseteq \bigcup_n S_n$
converging to $x$ such that $S_n \setminus A$ is finite for infinitely many $n$.

## Motivation

Property $\alpha_{1.5}$ is a sheaf amalgamation property in Arhangel'skii's $\alpha_i$ hierarchy, interpolating strictly between [$\alpha_1$](alpha-1.md) and [$\alpha_2$](alpha-2.md). Like the other $\alpha_i$ properties, it governs how families of sequences converging to a common point can be combined into a single convergent sequence, which is central to understanding products of [Fréchet–Urysohn](frechet-urysohn.md) and [sequential](sequential.md) spaces. Every [first countable](first-countable.md) space satisfies $\alpha_1$ and therefore $\alpha_{1.5}$, while separating $\alpha_{1.5}$ from $\alpha_1$ and $\alpha_2$ involves delicate combinatorial properties of countable convergence.
