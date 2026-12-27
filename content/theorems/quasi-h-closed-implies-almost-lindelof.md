---
name: Quasi-H-closed spaces are almost Lindelöf
kind: implication
hypotheses: [quasi-h-closed]
conclusion: almost-lindelof
status: lean
lean: TopologyByExample.QuasiHClosedSpace.almostLindelof
---
## Statement

Every [quasi-H-closed](../properties/quasi-h-closed.md) space is
[almost Lindelöf](../properties/almost-lindelof.md).

## Proof

Every open cover admits a finite subfamily whose closures cover the space.
That subfamily is countable. $\blacksquare$
