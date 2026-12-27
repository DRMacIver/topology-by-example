---
name: 'Point-countable bases give meta-Lindelöfness'
kind: general
concerns:
  properties: [meta-lindelof]
status: lean
lean: TopologyByExample.LadderSystems.HasPointCountableBase.metaLindelof
---
## Statement

If a space has a point-countable basis, then it is
[meta-Lindelöf](../properties/meta-lindelof.md).

## Proof

Given any open cover, keep every basic open set contained in at
least one member of the cover. Those sets still cover and their
family is point-countable. $\blacksquare$
