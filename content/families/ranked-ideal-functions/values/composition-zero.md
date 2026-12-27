---
property: compact-open-homeo-group
value: false
status: lean
lean: TopologyByExample.IdealPoint.System.function_discontinuous
lean_proof: 'by have := TopologyByExample.IdealPoint.Ranked.domain_uncountable; exact TopologyByExample.IdealPoint.Ranked.family.function_discontinuous (Or.inl h_zero)'
when: [zero]
---
After [splitting off a target factor](../results/absorption.md),
use clopen subsets of the remaining nowhere locally compact factor
to localize the [shears](../results/composition.md) witnessing
discontinuity of composition. $\blacksquare$
