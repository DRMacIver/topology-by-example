---
name: Countable spread and a point-countable base give hereditary Lindelöfness
kind: implication
hypotheses: [countable-spread, point-countable-base]
conclusion: hereditarily-lindelof
status: lean
lean: TopologyByExample.HasPointCountableBase.hereditarilyLindelof
---
## Statement

Every space with [countable spread](../properties/countable-spread.md)
and a [point-countable base](../properties/point-countable-base.md) is
[hereditarily Lindelöf](../properties/hereditarily-lindelof.md).

## Proof

Every subspace still has countable spread, and the traces of the
given base form a point-countable base. Thus the subspace is
[meta-Lindelöf](point-countable-base-implies-meta-lindelof.md)
and hence [Lindelöf](countable-spread-meta-lindelof-implies-lindelof.md).
$\blacksquare$
