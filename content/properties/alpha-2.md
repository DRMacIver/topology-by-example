---
name: '$\alpha_{2}$'
role: secondary
cross_ids:
  pi-base: P000212
lean: TopologyByExample.Alpha.Space .two X
lean_invariant: TopologyByExample.Alpha.space_iff
forms:
  adjective: '$\alpha_{2}$'
  predicate: 'is $\alpha_{2}$'
  negation: 'is not $\alpha_{2}$'
  plural: 'are $\alpha_{2}$'
  plural_negation: 'are not $\alpha_{2}$'
---
## Definition

A countably infinite set *converges* to $x$ if every neighbourhood of
$x$ contains all but finitely many points of the set.

A space has property **$\alpha_{2}$** if, for every point $x$ and every sequence
$(S_n)_{n\in\mathbb N}$ of countably infinite sets converging
to $x$, there is a countably infinite set $A \subseteq \bigcup_n S_n$
converging to $x$ such that $S_n \cap A$ is infinite for every $n$.

## Motivation

Property $\alpha_2$ asks for a single convergent sequence that meets each of countably many given sequences, all converging to the same point, in an infinite set. It is implied by [$\alpha_{1.5}$](../theorems/alpha-1-5-implies-alpha-2.md) and implies [$\alpha_3$](../theorems/alpha-2-implies-alpha-3.md). The second implication does not reverse: the [tree of increasing words](../spaces/increasing-word-tree/index.md) has $\alpha_3$ but not $\alpha_2$. Under the [continuum hypothesis](../axioms/ch.md) the first does not reverse either, since there is a [space with $\alpha_2$ but not $\alpha_{1.5}$](../spaces/matrix-alpha-2/index.md).
