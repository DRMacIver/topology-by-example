---
name: 'Point-countable bases near separable neighbourhoods'
kind: implication
hypotheses: [point-countable-base, locally-separable]
conclusion: locally-countable-base
status: lean
lean: TopologyByExample.HasPointCountableBase.locallyCountable
---
## Statement

A [locally separable](../properties/locally-separable.md) space with
a [point-countable base](../properties/point-countable-base.md) has
a [locally countable base](../properties/locally-countable-base.md).

## Proof

Any point-countable base works. At $x$ choose a neighbourhood $V$
with a countable dense subset $D$. Every member of the base meeting
$V$ contains a point of $D$, since the trace on $V$ is relatively
open. There are only countably many such members. $\blacksquare$
