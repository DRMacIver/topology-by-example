---
name: Submetrizable sequentially discrete spaces are anticompact
kind: implication
hypotheses: [sequentially-discrete, submetrizable]
conclusion: anticompact
status: lean
lean: TopologyByExample.SequentiallyDiscreteSpace.anticompactSpace_of_submetrizableSpace
---
## Statement

Every [submetrizable](../properties/submetrizable.md) [sequentially discrete](../properties/sequentially-discrete.md) space is [anticompact](../properties/anticompact.md).

## Proof

On a compact subspace $K$, the identity onto $K$ with a coarser metrizable topology is a continuous bijection from a compact space onto a Hausdorff space, hence a homeomorphism. So $K$ is compact metrizable, in particular hereditarily Lindelöf, and it is sequentially discrete, so it is finite by [the hereditarily Lindelöf case](sequentially-discrete-hereditarily-lindelof-implies-anticompact.md). $\blacksquare$
