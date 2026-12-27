---
name: "Real images of ordinal spaces"
kind: implication
hypotheses: [ordinal-space]
conclusion: functionally-countable
status: lean
lean: TopologyByExample.OrdinalTopologySpace.functionallyCountable
---
## Statement

Every [ordinal space](../properties/ordinal-space.md) is
[functionally countable](../properties/functionally-countable.md).

## Proof

Ordinal spaces are [scattered](ordinal-space-implies-scattered.md).
The compact initial segments $[0,\alpha]$ are open and cover the space,
so in the Lindelöf case it is $\sigma$-compact and hence
[functionally countable](sigma-compact-scattered-implies-functionally-countable.md).

Otherwise the space is
[$\omega$-bounded](ordinal-space-not-lindelof-implies-omega-bounded.md),
so it is [compact-bounded](omega-bounded-implies-compact-bounded.md).
Now apply the [compact-bounded case](compact-bounded-scattered-implies-functionally-countable.md). $\blacksquare$
