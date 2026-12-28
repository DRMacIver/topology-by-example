---
name: Hereditary separability of nodec spaces with only finite discrete subspaces
kind: implication
hypotheses: [nodec, no-infinite-discrete-subspace]
conclusion: hereditarily-separable
status: lean
lean: TopologyByExample.NodecSpace.hereditarilySeparable
---
## Statement

Every [nodec](../properties/nodec.md) space with
[no infinite discrete subspace](../properties/no-infinite-discrete-subspace.md)
is [hereditarily separable](../properties/hereditarily-separable.md).

## Proof

Both hypotheses [pass to subspaces](subspace-nodec.md), since
discreteness of a subset depends only on its own topology. It
therefore suffices to prove separability.

There are [countably many](no-infinite-discrete-subspace-implies-countable-regular-opens.md)
regular open sets. From each infinite one take a countably infinite
subset, and from each finite one take all its points. The union
of these choices is countable.

Every nonempty open set $U$ lies in the regular open set
$\operatorname{int}\overline U$ and misses only finitely many points
of it. Indeed, the omitted points lie in the nowhere dense boundary
of $U$, which is [discrete](nodec-iff-nowhere-dense-discrete.md) and
therefore finite. Thus $U$ meets the chosen set. $\blacksquare$
