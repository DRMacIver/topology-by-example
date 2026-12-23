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

Dieudonné completeness asks for a complete uniformity inducing the topology, and so extends [complete metrizability](../theorems/completely-metrizable-implies-dieudonne-complete.md) to non-metrizable spaces. It holds in every [paracompact Hausdorff](../theorems/paracompact-t2-implies-dieudonne-complete.md) space and in every [realcompact](../theorems/realcompact-implies-dieudonne-complete.md) space. As with metric spaces, completeness upgrades weak compactness properties: a [pseudocompact Dieudonné complete space is compact](../theorems/dieudonne-complete-pseudocompact-implies-compact.md).
