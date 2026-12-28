---
property: countable-tightness
value: true
when: [continuous, first-countable]
status: lean
lean: TopologyByExample.RankedTrace.tight
lean_proof: 'TopologyByExample.RankedTrace.tight h_continuous'
---
By the [closure alternative](../results/closure.md), only the case
of closure on a single copy needs attention. That copy is
[closed and first countable](../results/embedding.md), so a sequence
there suffices. $\blacksquare$
