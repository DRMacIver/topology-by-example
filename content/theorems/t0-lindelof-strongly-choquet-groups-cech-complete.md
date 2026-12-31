---
name: Čech completeness of Lindelöf strongly Choquet groups
kind: implication
hypotheses: [t0, admits-topological-group-structure, lindelof, strongly-choquet]
conclusion: cech-complete
status: lean
lean: TopologyByExample.ChoquetGroup.cech_complete
---
## Statement

Every [T₀](../properties/t0.md)
[Lindelöf](../properties/lindelof.md)
[strongly Choquet](../properties/strongly-choquet.md)
[topological group](../properties/admits-topological-group-structure.md)
is [Čech complete](../properties/cech-complete.md).

## Proof

Topological groups are
[completely regular](admits-group-implies-completely-regular.md), so the
T₀ assumption makes the group Tychonoff. The
[complete sequence of covers](lindelof-strongly-choquet-groups-complete-covers.md)
therefore gives Čech completeness by the
[cover criterion](cech-complete-cover-criterion.md). $\blacksquare$
