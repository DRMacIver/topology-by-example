---
property: k-omega-1-space
value: true
when: [countable-columns, countable-rows]
status: lean
lean: TopologyByExample.CofiniteCross.kOmega
---
The [weak bases](weakly-first-countable.md) give
[sequentiality](../../../theorems/weakly-first-countable-implies-sequential.md).
Every convergent sequence together with its limit is compact, so a set
closed on all compact subspaces contains the limits of its sequences.
This gives the [$k_1$ property](../../../properties/k1-space.md).
The [cofinal compact exhaustion](hemicompact.md) therefore
[detects closedness](../../../theorems/k1-space-hemicompact-implies-k-omega-1-space.md). $\blacksquare$
