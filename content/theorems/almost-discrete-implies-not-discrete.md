---
name: Almost discrete spaces are not discrete
kind: implication
hypotheses: [almost-discrete]
conclusion: ~discrete
status: lean
lean: TopologyByExample.AlmostDiscreteSpace.not_discreteTopology
---
## Statement

No [almost discrete](../properties/almost-discrete.md) space is
[discrete](../properties/discrete.md).

## Proof

By definition, an almost discrete space has a point $p$ whose singleton $\{p\}$
is not open, whereas in a discrete space every singleton is open. $\blacksquare$
