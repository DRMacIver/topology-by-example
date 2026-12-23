---
name: 'Dieudonné complete'
aliases: [completely uniformizable, topologically complete]
role: secondary
cross_ids:
  pi-base: P000221
lean: TopologyByExample.DieudonneCompleteSpace X
lean_invariant: TopologyByExample.Homeomorph.dieudonneComplete_iff
forms:
  adjective: 'Dieudonné complete'
  predicate: 'is Dieudonné complete'
  negation: 'is not Dieudonné complete'
  plural: 'are Dieudonné complete'
  plural_negation: 'are not Dieudonné complete'
---
## Definition

A space is **Dieudonné complete** if its topology is induced by some
complete uniformity. Completeness means that every Cauchy filter
converges. A proper filter is Cauchy if for every entourage $V$ there
is a set $A$ in the filter with $A \times A \subseteq V$.
The uniformity need not be separated.

## Motivation

Dieudonné completeness is the uniform-space generalisation of [complete metrizability](completely-metrizable.md): it asks whether a [completely regular](completely-regular.md) topology admits at least one complete uniformity. For Tychonoff spaces it is equivalent to being homeomorphic to a closed subspace of a product of metrizable spaces, and it is implied by both [paracompactness](paracompact.md) and [realcompactness](realcompact.md). The property is therefore a unifying completeness notion that encompasses compact, paracompact, and realcompact spaces alike.
