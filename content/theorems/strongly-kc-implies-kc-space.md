---
name: Strongly KC spaces are KC
kind: implication
hypotheses: [strongly-kc]
conclusion: kc-space
status: lean
lean: TopologyByExample.kc_of_stronglyKC
---
## Statement

Every [strongly KC](../properties/strongly-kc.md) space is [KC](../properties/kc-space.md).

## Proof

Every compact subset is countably compact, so it is closed. $\blacksquare$
