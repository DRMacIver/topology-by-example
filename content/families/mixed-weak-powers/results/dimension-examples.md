---
name: 'Two contrasting dimension profiles'
order: 22
status: lean
lean: TopologyByExample.WeakProduct.Switch.dimensions_differ
---
## Statement

For every infinite $I$ and every $L\subseteq I$, the
[groups giving different orbit counts](orbit-counts.md) for finite
$L$ also give different dimensions.

- For the additive real line, $M(G,I,L)$ is countable-dimensional
  and weakly infinite-dimensional.
- For the additive group of bounded real sequences with the subspace
  topology from $\mathbb R^{\mathbb N}$, neither property holds.

## Proof

*The line.* The rational and irrational subspaces of $\mathbb R$
both have clopen bases, using intervals with endpoints in the other
subspace. The [countable dimension criterion](countable-dimension.md)
therefore applies. Each finite power of $\mathbb R$ is likewise
countable-dimensional by taking products of the pieces. Since those
powers are second countable and completely normal, they are
[weakly infinite-dimensional](../../../theorems/countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional.md),
so the [finite power criterion](weak-dimension.md) applies as well.

*Bounded sequences.* This group contains the
[Hilbert cube](../../../spaces/hilbert-cube/weakly-infinite-dimensional.md)
as a closed subspace. Consequently it fails weak infinite-dimensionality.
It also fails countable dimension by the same implication for second
countable completely normal spaces. Both criteria now give the stated
failures. $\blacksquare$
