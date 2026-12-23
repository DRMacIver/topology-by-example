---
name: Tychonoff
aliases: []
role: secondary
cross_ids:
  pi-base: P000006
lean: CompletelyRegularSpace X ∧ T2Space X
lean_invariant: TopologyByExample.PropertyCombinations.Tychonoff.invariant
forms:
  adjective: Tychonoff
  predicate: is Tychonoff
  negation: is not Tychonoff
  plural: are Tychonoff
  plural_negation: are not Tychonoff
---
## Definition

A space $X$ is **Tychonoff** if it is [completely regular](completely-regular.md) and [Hausdorff](t2.md).

## Motivation

In a Tychonoff space the continuous real-valued functions separate points, and also separate points from closed sets. These are the spaces that can be embedded in compact Hausdorff spaces, and so the ones for which the [Stone–Čech compactification](../theorems/stone-cech-evaluation-compactification.md) contains the space itself. Every [normal Hausdorff](normal-hausdorff.md) space is Tychonoff, and every Tychonoff space is [regular](regular.md) and [Hausdorff](../theorems/tychonoff-implies-t2.md). The [Sorgenfrey plane](../spaces/sorgenfrey-plane/index.md) and the [Niemytzki plane](../spaces/niemytzki-plane/index.md) are Tychonoff but not normal.
