---
name: '$k_1$-Hausdorff $\Delta$-spaces are punctiform'
kind: implication
hypotheses: [k1-hausdorff, delta-set-space]
conclusion: punctiform
status: lean
lean: TopologyByExample.CompactTests.KOneHausdorff.punctiform_of_deltaSetSpace
---
## Statement

Every [$k_1$-Hausdorff](../properties/k1-hausdorff.md)
[$\Delta$-space](../properties/delta-set-space.md) is
[punctiform](../properties/punctiform.md).

## Proof

Let $K$ be a compact connected subspace. It is Hausdorff by hypothesis
and [inherits the $\Delta$ property](delta-set-space-continuous-injections.md).
Since $K$ is compact, it is
[scattered](t2-delta-set-space-compact-subsets.md). If $K$ is nonempty,
an isolated point of $K$ forms an open singleton, which is also closed
by Hausdorffness. Connectedness forces this singleton to be all of $K$.
$\blacksquare$
