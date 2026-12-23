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

Property $\alpha_{1.5}$ is one of a family of conditions on combining countably many sequences that converge to the same point into a single one. It is implied by [$\alpha_1$](../theorems/alpha-1-implies-alpha-1-5.md) and implies [$\alpha_2$](../theorems/alpha-1-5-implies-alpha-2.md). In particular every [first countable](first-countable.md) space has it. Under the [continuum hypothesis](../axioms/ch.md) neither implication reverses: there are spaces with [$\alpha_{1.5}$ but not $\alpha_1$](../spaces/matrix-alpha-1-5/index.md) and with [$\alpha_2$ but not $\alpha_{1.5}$](../spaces/matrix-alpha-2/index.md).
