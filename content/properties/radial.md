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
$(x_\alpha)_{\alpha < \kappa}$ of points of $A$ converging to $x$. This means
that for every neighbourhood $U$ of $x$ there is a $\beta < \kappa$ such
that $x_\alpha \in U$ whenever $\beta \le \alpha < \kappa$.

Equivalently, each such $x$ is the limit of a nonempty well-ordered subset of
$A$. If a value occurs cofinally often, it belongs to every neighbourhood of
$x$, so its singleton suffices. Otherwise, for each value $a$ in the sequence,
let $u(a)$ be the least index $\beta$ such that $x_\alpha \ne a$ for all
$\alpha \ge \beta$. Choose one value for each distinct bound and order the
chosen values by increasing bound. If a neighbourhood contains the original
tail from $\gamma$ onwards, it contains every chosen $a$ with $u(a) > \gamma$,
since each such $a$ occurs in that tail. These values form a nonempty tail
of the new order because $u(x_\gamma) > \gamma$.

## Motivation

In a radial space every point in the closure of a set is the limit of a transfinite sequence from the set. The property extends the [Fréchet–Urysohn](../theorems/frechet-urysohn-implies-radial.md) one, which uses ordinary sequences, and it holds in every [linearly orderable](../theorems/linearly-orderable-implies-radial.md) space. The [one-point extension of $\omega_1$](../spaces/omega-one-plus-one/index.md) is radial but not Fréchet–Urysohn. With [countable tightness](../theorems/radial-countable-tightness-implies-frechet-urysohn.md) ordinary sequences suffice again. The weaker [pseudoradial](../theorems/radial-implies-pseudoradial.md) property allows the process to be repeated.
