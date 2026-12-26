---
name: Almost Lindelöf spaces are weakly Lindelöf
kind: implication
hypotheses: [almost-lindelof]
conclusion: weakly-lindelof
status: lean
lean: TopologyByExample.AlmostLindelofSpace.weaklyLindelof
---
## Statement

Every [almost Lindelöf](../properties/almost-lindelof.md) space is
[weakly Lindelöf](../properties/weakly-lindelof.md).

## Proof

Given an open cover, take a countable subfamily whose closures cover the space.
The closure of its union contains all those closures, so the union is dense. $\blacksquare$
