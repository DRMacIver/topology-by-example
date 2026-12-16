---
name: 'Subparacompact spaces with the cofinite topology are countable'
kind: implication
hypotheses: [has-cofinite-topology, subparacompact]
conclusion: countable
status: lean
lean: TopologyByExample.Refinements.countable_of_cofinite_subpara
cross_ids:
  pi-base: [T000799]
---
## Statement

Every subparacompact space with the cofinite topology is countable.

## Proof

Assume the space is infinite and cover it by the complements of
singletons. Take a sequence of open refinements covering each point
exactly once at some stage. Each refinement has two distinct nonempty
members, since no member is the whole space. Their intersection is
cofinite, so only finitely many points can be covered exactly once
at that stage. The space is the countable union of these finite sets. $\blacksquare$
