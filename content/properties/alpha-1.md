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

Given countably many sequences converging to the same point, property $\alpha_1$ provides one convergent sequence that contains all but finitely many terms of each of them. It is the strongest of a chain of five such properties: it is followed by [$\alpha_{1.5}$](../theorems/alpha-1-implies-alpha-1-5.md), [$\alpha_2$](alpha-2.md), [$\alpha_3$](alpha-3.md) and [$\alpha_4$](alpha-4.md), and each implies the next. Every [first countable](../theorems/first-countable-implies-alpha-1.md) space has it, and more generally so does every [$W$-space](../theorems/w-space-implies-alpha-1.md).
