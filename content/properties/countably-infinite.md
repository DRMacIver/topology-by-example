---
name: Countably infinite
aliases: ['Cardinality $\aleph_0$']
role: secondary
cross_ids:
  pi-base: P000181
lean: Cardinal.mk X = Cardinal.aleph0
lean_invariant: TopologyByExample.Homeomorph.cardinalityAleph0_iff
forms:
  adjective: countably infinite
  predicate: is countably infinite
  negation: is not countably infinite
  plural: are countably infinite
  plural_negation: are not countably infinite
---
## Definition

A space $X$ is **countably infinite** if its underlying set has cardinality
$\aleph_0$, the cardinality of $\mathbb{N}$.

## Motivation

Countably infinite spaces are the smallest infinite topological spaces, sitting immediately above [finite](finite.md) spaces inside the class of [countable](countable.md) spaces. Many topological phenomena that vanish on finite spaces—such as non-compactness, non-trivial convergent sequences, and connected Hausdorff spaces with no non-trivial paths—first appear at cardinality $\aleph_0$. Because every countably infinite space is automatically separable and Lindelöf, the class isolates how much structure can fail even under the strongest global countability constraints.
