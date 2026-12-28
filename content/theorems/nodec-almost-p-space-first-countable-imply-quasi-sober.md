---
name: Quasi-sobriety of first countable nodec almost P-spaces
kind: implication
hypotheses: [nodec, almost-p-space, first-countable]
conclusion: quasi-sober
status: lean
lean: TopologyByExample.NodecSpace.quasiSober_of_firstCountable
---
## Statement

Every [first countable](../properties/first-countable.md)
[nodec](../properties/nodec.md)
[almost P-space](../properties/almost-p-space.md)
is [quasi-sober](../properties/quasi-sober.md).

## Proof

Every singleton has
[saturation with nonempty interior](almost-p-space-first-countable-saturations.md).
This [suffices for quasi-sobriety](nodec-saturations-imply-quasi-sober.md)
in a nodec space. $\blacksquare$
