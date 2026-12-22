---
name: Non-Toronto lower set topologies of prescribed infinite cardinality
kind: general
concerns: {properties: [artinian, hereditarily-connected, toronto, compact, lindelof]}
status: lean
lean: TopologyByExample.LowerOrdinal.exists_nonToronto
---
## Statement

For every infinite cardinal $\kappa$, there are ordinals of size $\kappa$
whose [lower set topologies](ordinal-lower-topology-sizes-and-covers.md)
fail to be [Toronto](../properties/toronto.md) and realise each of the
following possibilities.

- [Compact](../properties/compact.md) and [Lindelöf](../properties/lindelof.md).
- Lindelöf but noncompact.
- Neither compact nor Lindelöf, provided $\kappa$ is uncountable.

## Proof

Regard $\kappa$ as its initial ordinal. Take the ordinal sum $\kappa+\beta$,
where $\beta$ is $1$, $\omega$, or $\omega_1$, respectively. In the last
case assume $\kappa$ is uncountable. Each sum has cardinality $\kappa$,
since $|\beta|\leq\kappa$. The first summand is a proper initial segment
of full cardinality, so the [Toronto criterion](toronto-lower-sets-well-order.md)
fails.

A cofinal subset of the sum must meet the last summand in a cofinal
subset of that summand. Conversely, any such subset is cofinal in the sum.
The respective cofinalities are therefore $1$, $\aleph_0$ and $\aleph_1$.
The [ordinal criteria](ordinal-lower-topology-sizes-and-covers.md) give
the stated covering properties. $\blacksquare$
