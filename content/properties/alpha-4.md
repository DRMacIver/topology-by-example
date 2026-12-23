---
name: '$\alpha_{4}$'
role: secondary
cross_ids:
  pi-base: P000214
lean: TopologyByExample.Alpha.Space .four X
lean_invariant: TopologyByExample.Alpha.space_iff
forms:
  adjective: '$\alpha_{4}$'
  predicate: 'is $\alpha_{4}$'
  negation: 'is not $\alpha_{4}$'
  plural: 'are $\alpha_{4}$'
  plural_negation: 'are not $\alpha_{4}$'
---
## Definition

A countably infinite set *converges* to $x$ if every neighbourhood of
$x$ contains all but finitely many points of the set.

A space has property **$\alpha_{4}$** if, for every point $x$ and every sequence
$(S_n)_{n\in\mathbb N}$ of countably infinite sets converging
to $x$, there is a countably infinite set $A \subseteq \bigcup_n S_n$
converging to $x$ such that $S_n \cap A$ is nonempty for infinitely many $n$.

## Motivation

Property $\alpha_4$ is the weakest of the conditions [$\alpha_1$](alpha-1.md), [$\alpha_{1.5}$](alpha-1-5.md), [$\alpha_2$](alpha-2.md), [$\alpha_3$](../theorems/alpha-3-implies-alpha-4.md) and $\alpha_4$: the single convergent sequence need only meet infinitely many of the given ones. Together with the [Fréchet–Urysohn](frechet-urysohn.md) property it gives [countable strong fan tightness](../theorems/frechet-urysohn-alpha-4-implies-countable-strong-fan-tightness.md). The [sequential fan](../spaces/sequential-fan/index.md) is Fréchet–Urysohn but does not have property $\alpha_4$.
