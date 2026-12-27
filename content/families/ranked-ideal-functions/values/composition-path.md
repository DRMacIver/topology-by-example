---
property: compact-open-homeo-group
value: false
status: lean
lean: TopologyByExample.IdealPoint.System.function_discontinuous
lean_proof: 'by have := TopologyByExample.IdealPoint.Ranked.domain_uncountable; exact TopologyByExample.IdealPoint.Ranked.family.function_discontinuous (Or.inr h_moves)'
when: [moves]
---
A [target factor splits off](../results/absorption.md). The other
factor is nowhere locally compact and completely regular. A path
in the target gives [shears](../results/composition.md) obstructing
continuity of composition in the compact-open topology. $\blacksquare$
