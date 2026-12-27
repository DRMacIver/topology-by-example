---
property: countable-dense-homogeneous
value: false
when: [excludes]
status: lean
lean: TopologyByExample.JonesGraph.Example.not_cdh_of_guarded
lean_proof: 'TopologyByExample.JonesGraph.Example.not_cdh_of_guarded A h_excludes'
---
Choose a [countable dense set](separable.md) $D$ and then a countable
dense set $E$ with [separated differences](../results/differences.md).
Any homeomorphism matching them would have a graph whose closure is
[eligible for the linear construction](../results/matching-obstruction.md).
Excluding that relation contradicts the [closure obstruction](../results/closure.md). $\blacksquare$
