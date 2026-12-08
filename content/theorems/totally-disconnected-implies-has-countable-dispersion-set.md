---
name: Totally disconnected spaces have a countable dispersion set
kind: implication
hypotheses:
- totally-disconnected
conclusion: has-countable-dispersion-set
status: lean
lean: TopologyByExample.PolishSpaces.totallyDisconnected_hasCountableDispersionSet
---
## Statement

Every [totally disconnected](../properties/totally-disconnected.md) space [has a countable dispersion set](../properties/has-countable-dispersion-set.md).

## Proof

The empty set is countable and its complement is the whole totally disconnected space. $\blacksquare$
