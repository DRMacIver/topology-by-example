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
