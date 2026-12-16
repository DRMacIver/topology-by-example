---
name: 'Almost discrete spaces have countable dispersion sets'
kind: implication
hypotheses: [almost-discrete]
conclusion: has-countable-dispersion-set
status: lean
lean: TopologyByExample.AlmostDiscreteSpace.countableDispersion
---
## Statement

Every [almost discrete](../properties/almost-discrete.md) space has a
[countable dispersion set](../properties/has-countable-dispersion-set.md).

## Proof

Removing the unique nonisolated point leaves a discrete space, which
is totally disconnected. $\blacksquare$
