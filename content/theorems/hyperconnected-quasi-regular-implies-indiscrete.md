---
name: Hyperconnected quasi-regular spaces are indiscrete
kind: implication
hypotheses: [hyperconnected, quasi-regular]
conclusion: indiscrete
status: lean
lean: TopologyByExample.QuasiRegularSpace.indiscrete_of_preirreducible
---
## Statement

Every [hyperconnected](../properties/hyperconnected.md)
[quasi-regular](../properties/quasi-regular.md) space is [indiscrete](../properties/indiscrete.md).

## Proof

Every nonempty open set contains the closure of a nonempty open set.
In a hyperconnected space each such closure is the entire space. $\blacksquare$
