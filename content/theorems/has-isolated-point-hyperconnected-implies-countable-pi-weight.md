---
name: A hyperconnected space with an isolated point has countable π-weight
kind: implication
hypotheses: [has-isolated-point, hyperconnected]
conclusion: countable-pi-weight
status: lean
lean: TopologyByExample.countablePiWeight_of_hyperconnected_isolated
---
## Statement

Every [hyperconnected](../properties/hyperconnected.md) space with
[an isolated point](../properties/has-isolated-point.md) has
[countable π-weight](../properties/countable-pi-weight.md).

## Proof

The open singleton of the isolated point meets every nonempty open
set. Thus it is contained in every nonempty open set and forms a
one-element π-base. $\blacksquare$
