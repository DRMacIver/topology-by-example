---
name: T₀ nodec spaces with a countable $k$-network are countable
kind: implication
hypotheses: [nodec, countable-k-network, t0]
conclusion: countable
status: lean
lean: TopologyByExample.NodecSpace.countable_of_kNetwork
---
## Statement

Every [$T_0$](../properties/t0.md) [nodec](../properties/nodec.md) space
with a [countable $k$-network](../properties/countable-k-network.md)
is [countable](../properties/countable.md).

## Proof

Suppose first that the space is [hyperconnected](../properties/hyperconnected.md).
It has [only finitely many regular open sets](hyperconnected-implies-countable-regular-opens.md),
so every subset of a compact set is
[compact](nodec-countable-regular-opens-compact-subsets.md). In particular
this holds for the range of each convergent sequence, since adjoining
a limit makes the range compact. Thus there are only
[countably many closed points](countable-k-network-compact-ranges.md).

A nonclosed singleton cannot be nowhere dense, so its closure contains
a nonempty open set. In a hyperconnected space this makes the singleton
dense. At most one such singleton exists by $T_0$.

In general the $k$-network is a
[countable network](countable-k-network-implies-countable-network.md).
Thus the space is [Lindelöf Σ](countable-network-implies-lindelof-sigma.md),
so [all but countably many points](nodec-lindelof-sigma-hyperconnected.md)
belong to hyperconnected open sets. Their union is
[Lindelöf](countable-network-implies-hereditarily-lindelof.md),
so countably many such sets suffice. Each is
[nodec](subspace-nodec.md) and $T_0$. Restricting the $k$-network
gives a $k$-network there, since compact subsets remain compact in the
whole space and open sets are traces of open sets. The first case
makes each of these subspaces countable. $\blacksquare$
