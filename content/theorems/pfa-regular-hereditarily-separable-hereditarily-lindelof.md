---
name: 'Under $\mathsf{PFA}$, regular hereditarily separable spaces are hereditarily Lindelöf'
kind: general
status: lean
axioms: [pfa]
lean: TopologyByExample.NoS.hereditarilyLindelof_of_pfa
concerns:
  properties: [regular, hereditarily-separable, hereditarily-lindelof]
---
## Statement

Under the [Proper Forcing Axiom](../axioms/pfa.md), every
[regular](../properties/regular.md)
[hereditarily separable](../properties/hereditarily-separable.md) space is
[hereditarily Lindelöf](../properties/hereditarily-lindelof.md).

## Proof

Every discrete subspace is separable, so it is countable since its only
dense subset is the whole subspace. This gives
[countable spread](hereditarily-separable-implies-countable-spread.md).
The [theorem for regular spaces of countable spread](pfa-regular-spread-hereditarily-lindelof.md)
now gives the conclusion. $\blacksquare$
