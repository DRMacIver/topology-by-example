---
name: 'A connected space with a locally countable base'
kind: implication
hypotheses: [locally-countable-base, connected]
conclusion: second-countable
status: lean
lean: TopologyByExample.HasLocallyCountableBase.secondCountable_of_preconnected
---
## Statement

A [connected space](../properties/connected.md) with a
[locally countable base](../properties/locally-countable-base.md)
is [second countable](../properties/second-countable.md).

## Proof

Use the base of nonempty open sets with
[countable intersection graph components](locally-countable-base-implies-sigma-discrete-base.md).
The union of each component is open and disjoint from the unions of
the other components. These unions cover the space, so they are
also closed. There can be at most one component, which leaves a
countable base. $\blacksquare$
