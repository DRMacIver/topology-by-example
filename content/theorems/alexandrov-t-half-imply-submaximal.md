---
name: 'Alexandrov $T_{1/2}$ spaces are submaximal'
kind: implication
hypotheses: [alexandrov, t-half]
conclusion: submaximal
status: lean
lean: TopologyByExample.THalfSpace.submaximal_of_alexandrov
---
## Statement

Every [Alexandrov](../properties/alexandrov.md)
[$T_{1/2}$](../properties/t-half.md) space is
[submaximal](../properties/submaximal.md).

## Proof

A dense set contains every isolated point. Its complement therefore
consists of closed points by $T_{1/2}$. In an Alexandrov space an
arbitrary union of closed sets is closed, so the dense set is open. $\blacksquare$
