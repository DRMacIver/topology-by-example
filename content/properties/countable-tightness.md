---
name: Countable tightness
aliases: [Countably tight]
cross_ids:
  pi-base: P000081
lean: TopologyByExample.CountablyTightSpace X
lean_invariant: TopologyByExample.Homeomorph.countablyTightSpace_iff
forms:
  noun: countable tightness
  predicate: has countable tightness
  negation: does not have countable tightness
  plural: have countable tightness
  plural_negation: do not have countable tightness
---
## Definition

A space $X$ has **countable tightness** if for every subset $A \subseteq X$ and
every point $x \in \overline{A}$, there is a countable subset $C \subseteq A$
such that $x \in \overline{C}$.

## Motivation

Countable tightness expresses that the closure operator is determined by countable subsets, even when convergent sequences do not suffice. It is a common generalisation of [first-countability](first-countable.md), the [Fréchet–Urysohn](frechet-urysohn.md) property, and [sequential](sequential.md) spaces, and it is also implied by [hereditary separability](hereditarily-separable.md). In compact Hausdorff spaces and function spaces with the pointwise topology, countable tightness is a fundamental invariant that interacts closely with Lindelöfness and cardinal arithmetic.
