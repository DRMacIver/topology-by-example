---
name: Local countability obstructs resolvability in weakly Volterra spaces
kind: implication
hypotheses: [locally-countable, t1, weakly-volterra]
conclusion: ~resolvable
status: lean
lean: TopologyByExample.LocallyCountableSpace.not_resolvable_of_weaklyVolterra
---
## Statement

A [locally countable](../properties/locally-countable.md)
[$T_1$](../properties/t1.md) [weakly Volterra](../properties/weakly-volterra.md)
space is [irresolvable](../properties/resolvable.md).

## Proof

Take a [dense open set $U$ on which all traces are $G_\delta$](locally-countable-dense-open-gdelta-traces.md).
Each dense set meets $U$ in a dense set, since every nonempty open
set meets $U$ in a nonempty open set. Two disjoint dense sets would
therefore yield two disjoint dense $G_\delta$ sets, contradicting
the weak Volterra property. $\blacksquare$
