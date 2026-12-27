---
name: 'A real-factorizable group failing weak Lindelöfness'
kind: general
concerns: {properties: [admits-topological-group-structure, weakly-lindelof, p-space, t2]}
status: lean
lean: TopologyByExample.OrdinalTail.second_counterexample
references:
  - source: pearl-2003-topology-proceedings-problems
    locator: 'Contributed Problems L20 and L24, p. 35 (PDF p. 41)'
    note: 'For the definition and the second question of L24.'
  - source: arhangelskii-tkachenko-2008-topological-groups
    locator: 'Lemma 8.6.15 and Example 8.6.16, pp. 557–558'
    note: 'For another real-factorizable P-group which is not weakly Lindelöf, given by the even supports in a σ-product of two-point groups.'
---
## Statement

The Hausdorff Boolean P-group
[$G(\omega_2)$](../spaces/ordinal-tail-second/index.md)
is [$\mathbb R$-factorizable](real-factorization-narrow.md)
and is not [weakly Lindelöf](../properties/weakly-lindelof.md).

## Proof

The [ordinal-tail construction](../families/ordinal-tail-groups/index.md)
gives a [topological group](../families/ordinal-tail-groups/values/group.md)
which is [Hausdorff](../families/ordinal-tail-groups/values/t2.md)
and a [P-space](../families/ordinal-tail-groups/values/p-space.md).
Since $\operatorname{cf}\omega_2=\aleph_2$, the
[factorisation criterion](../families/ordinal-tail-groups/results/factor.md)
gives real factorisation while the
[covering criterion](../families/ordinal-tail-groups/results/covers.md)
rules out weak Lindelöfness. $\blacksquare$
