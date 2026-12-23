---
name: Radial
aliases: [Fréchet chain net]
role: secondary
cross_ids:
  pi-base: P000172
lean: TopologyByExample.RadialSpace X
lean_invariant: TopologyByExample.Homeomorph.radialSpace_iff
definition_note:
  note: >-
    The formal definition asks for a well-ordered subset S ⊆ A converging to x;
    TopologyByExample.exists_wellOrdered_subset_of_net shows this is equivalent to
    allowing an arbitrary well-ordered transfinite sequence (possibly with repeated
    terms) in A converging to x.
  lean: [TopologyByExample.exists_wellOrdered_subset_of_net, TopologyByExample.RadialSpace.of_net]
forms:
  adjective: radial
  predicate: is radial
  negation: is not radial
  plural: are radial
  plural_negation: are not radial
---
## Definition

A space $X$ is **radial** if for every subset $A \subseteq X$ and every point
$x \in \overline{A}$, there is a well-ordered transfinite sequence
$(x_\alpha)_{\alpha < \kappa}$ of points of $A$ converging to $x$ (meaning that
every neighbourhood of $x$ contains a tail $\{x_\alpha : \beta \le \alpha < \kappa\}$).

Equivalently, every such closure point is the limit of a well-ordered subset of
$A$: if a single point appears cofinally often in a converging transfinite
sequence then the one-point sequence consisting of that point converges to $x$,
and otherwise ordering the occurring values by their strict upper bounds yields
an injective cofinal subsequence.

## Motivation

In a radial space every point in the closure of a set is the limit of a transfinite sequence from the set. The property extends the [Fréchet–Urysohn](../theorems/frechet-urysohn-implies-radial.md) one, which uses ordinary sequences, and it holds in every [linearly orderable](../theorems/linearly-orderable-implies-radial.md) space. The [one-point extension of $\omega_1$](../spaces/omega-one-plus-one/index.md) is radial but not Fréchet–Urysohn. With [countable tightness](../theorems/radial-countable-tightness-implies-frechet-urysohn.md) ordinary sequences suffice again. The weaker [pseudoradial](../theorems/radial-implies-pseudoradial.md) property allows the process to be repeated.
