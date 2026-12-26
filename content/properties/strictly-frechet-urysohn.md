---
name: Strictly Fréchet–Urysohn
aliases: [strictly Fréchet, strictly Frechet-Urysohn, strict Fréchet property]
role: secondary
counted: false
lean: (TopologyByExample.StrictlyFrechetUrysohn X)
lean_invariant: TopologyByExample.StrictlyFrechetUrysohn.invariant
forms:
  adjective: strictly Fréchet–Urysohn
  predicate: is strictly Fréchet–Urysohn
  negation: is not strictly Fréchet–Urysohn
  plural: are strictly Fréchet–Urysohn
  plural_negation: are not strictly Fréchet–Urysohn
---
## Definition

A space $X$ is **strictly Fréchet–Urysohn** if for every sequence
$(A_n)_{n\in\mathbb N}$ of subsets of $X$ and each
$x\in\bigcap_n\overline{A_n}$, there are points $a_n\in A_n$ such that
$a_n\to x$.

## Motivation

[Strong Fréchet–Urysohn selection](strongly-frechet-urysohn.md) asks for
this conclusion when the sets decrease. Arbitrary sets can require a
different kind of choice from one index to the next. For instance, the
[tree of increasing words](../spaces/increasing-word-tree/index.md)
is [Fréchet–Urysohn](../spaces/increasing-word-tree/frechet-urysohn.md)
and has [$\alpha_3$](../spaces/increasing-word-tree/alpha-3.md) but
[fails $\alpha_2$](../spaces/increasing-word-tree/alpha-2.md).
It therefore admits [strong selection](../theorems/frechet-urysohn-alpha-4-implies-strongly-frechet-urysohn.md)
but [fails strict selection](../theorems/strictly-frechet-urysohn-implies-alpha-2.md).

[First countability](../theorems/first-countable-implies-strictly-frechet-urysohn.md)
suffices for strict selection. Another source is the
[pointwise function space](../theorems/pointwise-developable-selection.md)
on a [Gerlits–Nagy γ-space](gamma-space.md) with a [developable](developable.md) target.
