---
name: 'Countable type in Lindelöf strongly Choquet groups'
kind: implication
hypotheses: [admits-topological-group-structure, lindelof, strongly-choquet]
conclusion: countable-type
status: lean
lean: TopologyByExample.ChoquetGroup.countableType
---
## Statement

Every [Lindelöf](../properties/lindelof.md)
[strongly Choquet](../properties/strongly-choquet.md)
[topological group](../properties/admits-topological-group-structure.md)
has [countable type](../properties/countable-type.md).

## Proof

Pass to the [Kolmogorov quotient](../operators/kolmogorov-quotient.md).
It admits a [topological group structure](kolmogorov-quotient-admits-topological-group-structure.md)
and is [Lindelöf](kolmogorov-quotient-lindelof.md) and
[strongly Choquet](kolmogorov-quotient-strongly-choquet.md).
Being $T_0$, it is
[Čech complete](t0-lindelof-strongly-choquet-groups-cech-complete.md).
It therefore has [countable type](cech-complete-implies-countable-type.md),
which [lifts to the group](kolmogorov-quotient-countable-type.md). $\blacksquare$

## Notes

The group has [pointwise countable type](countable-type-implies-pointwise-countable-type.md).
Thus [$\alpha_4$ implies $\alpha_1$](alpha-4-pointwise-countable-type-group-implies-alpha-1.md)
in this class.
