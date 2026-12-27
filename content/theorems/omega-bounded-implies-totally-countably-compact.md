---
name: 'ω-boundedness implies total countable compactness'
kind: implication
hypotheses: [omega-bounded]
conclusion: totally-countably-compact
status: lean
lean: TopologyByExample.TotallyCountablyCompactSpace.of_omegaBounded
---
## Statement

Every [ω-bounded](../properties/omega-bounded.md) space
is [totally countably compact](../properties/totally-countably-compact.md).

## Proof

The range of any sequence is countable, so its closure is a compact set
containing every term. $\blacksquare$
