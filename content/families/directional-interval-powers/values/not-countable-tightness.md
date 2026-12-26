---
property: countable-tightness
value: false
when: [uncountable]
status: lean
lean: TopologyByExample.DirectionalInterval.not_countablyTight
lean_proof: 'TopologyByExample.DirectionalInterval.not_countablyTight ι'
---
Take the [dense set of points of countable support](../results/sequentiality.md).
Given any countable subset of it, some index lies outside all
of its supports. At that index every member has value $R(0)$,
and so does every point of its closure since
[singletons are closed](t1.md). Thus this closure misses the
constant point with value $L(1)$. $\blacksquare$
