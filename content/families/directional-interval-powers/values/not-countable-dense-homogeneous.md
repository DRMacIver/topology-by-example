---
property: countable-dense-homogeneous
value: false
when: [small]
status: lean
lean: TopologyByExample.DirectionalInterval.not_cdh
lean_proof: 'TopologyByExample.DirectionalInterval.not_cdh h_small'
---
Take a countable dense subset by [separability](separable.md)
and apply the retraction $C\Pi$ onto the
[central cube](../results/central-cube.md). Its image is countable
and dense in the cube and hence dense in $D^I$. Adjoin one
[noncentral point](../results/noncentral.md) to obtain a second
countable dense subset. No homeomorphism carries the first subset
onto the second, since [centres remain centres](../results/invariant-centres.md). $\blacksquare$
