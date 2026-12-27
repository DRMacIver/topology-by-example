---
name: 'Local bounds in countably many families give a pointwise bound'
kind: implication
hypotheses: [sigma-locally-countable-base]
conclusion: point-countable-base
status: lean
lean: TopologyByExample.HasSigmaLocallyCountableBase.pointCountable
---
## Statement

A [σ-locally countable base](../properties/sigma-locally-countable-base.md)
is [point-countable](../properties/point-countable-base.md).

## Proof

In each family the sets containing $x$ all meet any chosen
neighbourhood of $x$. Choosing one which meets only countably many
members shows that the family has at most countably many members
containing $x$. Take the countable union over the families. $\blacksquare$
