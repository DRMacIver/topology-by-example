---
property: compact
when: [infinite]
value: false
status: lean
lean: TopologyByExample.MooreGraphs.Data.compact_iff
lean_proof: 'fun h ↦ by have := (TopologyByExample.MooreGraphs.Data.compact_iff A).mp h; exact _root_.not_finite V'
---
The [vertices](../results/vertices.md) form an infinite closed
[discrete](../results/discrete-vertices.md) subspace. Its singleton cover has no finite subcover. $\blacksquare$
