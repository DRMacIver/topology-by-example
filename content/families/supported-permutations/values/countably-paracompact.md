---
property: countably-paracompact
value: true
when: [supported, contains]
status: lean
lean: TopologyByExample.PointwisePerm.Data.restricted_countably_paracompact
lean_proof: 'TopologyByExample.PointwisePerm.Data.restricted_countably_paracompact d h_supported h_contains'
---
Each countable open cover has a [disjoint open refinement](../results/countable-covers.md).
Such a partition is locally finite, since each member is itself
an open neighbourhood missing all the others. $\blacksquare$
