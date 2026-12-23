---
name: 'Čech complete'
aliases: [topologically complete]
role: secondary
cross_ids:
  pi-base: P000063
lean: TopologyByExample.CechCompleteSpace X
lean_invariant: TopologyByExample.Homeomorph.cechComplete_iff
definition_note:
  note: The formal definition uses the neighbourhood cover criterion. The two declarations prove the compactification criterion in both directions.
  lean:
  - TopologyByExample.CechCompleteSpace.isGδ_range
  - TopologyByExample.CechCompleteSpace.of_isGδ_range
forms:
  adjective: 'Čech complete'
  predicate: 'is Čech complete'
  negation: 'is not Čech complete'
  plural: 'are Čech complete'
  plural_negation: 'are not Čech complete'
---
## Definition

A [Tychonoff](tychonoff-space.md) space is **Čech complete** if it is
a $G_\delta$ subset of some Hausdorff compactification.

Equivalently, one can choose neighbourhoods $U_n(x)$ for all $x \in X$
and $n \in \mathbb N$ so that any ultrafilter on $X$ containing some
$U_n(x_n)$ for each $n$ converges in $X$. The [cover criterion](../theorems/cech-complete-cover-criterion.md)
also shows that the $G_\delta$ condition then holds in every Hausdorff
compactification.

## Motivation

Čech completeness extends the notion of completeness beyond metric spaces. It holds in every [completely metrizable](../theorems/completely-metrizable-implies-cech-complete.md) space and in every [weakly locally compact Hausdorff](../theorems/weakly-locally-compact-t2-implies-cech-complete.md) space. Every Čech complete space is a [Baire](baire.md) space, and a Čech complete [metrizable](metrizable.md) space is [completely metrizable](completely-metrizable.md). The [Niemytzki plane](../spaces/niemytzki-plane/index.md) is Čech complete without being metrizable or locally compact.
