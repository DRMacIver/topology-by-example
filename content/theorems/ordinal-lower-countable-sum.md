---
name: Countably many consecutive copies of an uncountable initial ordinal
kind: general
concerns: {properties: [artinian, hereditarily-connected, t0, toronto, compact, lindelof, locally-countable]}
status: lean
lean: TopologyByExample.LowerOrdinal.countable_sum_initial
---
## Statement

Let $\kappa$ be an uncountable cardinal, regarded as an initial ordinal.
Give $\kappa\cdot\omega$ the
[lower set topology](ordinal-lower-topology-sizes-and-covers.md).
The space has size $\kappa$ and is
[Lindelöf](../properties/lindelof.md) but
[noncompact](../properties/compact.md). It is neither
[Toronto](../properties/toronto.md) nor
[locally countable](../properties/locally-countable.md).
Every nonempty closed set is uncountable.

## Proof

The ordinal consists of countably many consecutive copies of $\kappa$,
so its size is $\kappa$ and the first points of the copies are cofinal.
It has no last point, hence cofinality $\aleph_0$. It is strictly larger
than $\kappa$, and therefore larger than $\omega_1$. These facts give
all the asserted covering, Toronto and local size properties by the
[ordinal criteria](ordinal-lower-topology-sizes-and-covers.md).

A closed set containing any point contains every later point, in
particular the whole of the next copy of $\kappa$. $\blacksquare$
