---
name: 'A point-countable base gives countable local bases'
kind: implication
hypotheses: [point-countable-base]
conclusion: first-countable
status: lean
lean: TopologyByExample.HasPointCountableBase.firstCountable
---
## Statement

Every space with a [point-countable base](../properties/point-countable-base.md)
is [first countable](../properties/first-countable.md).

## Proof

At $x$ take all the basic open sets containing $x$. They form
a neighbourhood base at $x$ and are countable by hypothesis. $\blacksquare$
