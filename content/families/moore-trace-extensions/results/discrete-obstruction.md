---
name: 'An uncountable closed discrete set under CH'
order: 15
when: [uncountable-discrete]
axioms: [ch]
status: lean
lean: TopologyByExample.MooreTraces.Data.discrete_obstruction
---
## Statement

Assume the [continuum hypothesis](../../../axioms/ch.md).
If $X$ has an uncountable closed discrete subspace, then $Y$
is neither [normal](../../../properties/normal.md) nor
[countably paracompact](../../../properties/countably-paracompact.md).

## Proof

The closed discrete set has size at least
$\aleph_1=\mathfrak c$. Its image is
[closed and discrete](../values/closed-discrete-continuum.md).
The [normality](../values/normal.md) and
[countable paracompactness](../values/countably-paracompact.md)
obstructions now apply. $\blacksquare$
