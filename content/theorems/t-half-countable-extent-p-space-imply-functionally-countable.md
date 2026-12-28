---
name: 'Real images of $T_{1/2}$ P-spaces of countable extent'
kind: implication
hypotheses: [t-half, countable-extent, p-space]
conclusion: functionally-countable
status: lean
lean: TopologyByExample.FunctionallyCountable.of_pSpace_countableExtent
---
## Statement

Every [$T_{1/2}$](../properties/t-half.md) [P-space](../properties/p-space.md)
of [countable extent](../properties/countable-extent.md) is
[functionally countable](../properties/functionally-countable.md).

## Proof

Let $f\colon X\to\mathbb R$ be continuous. Each fibre is a $G_\delta$
set and hence open. The nonempty fibres therefore form a locally finite
family, since each meets only itself.

Every singleton closure contains a closed point. Indeed, if $\{x\}$
is not closed, take $y\ne x$ in its closure. Every neighbourhood of
$y$ contains $x$, so $\{y\}$ is not open and must be closed. The
[bound on locally finite families](countable-extent-locally-finite-closed-points.md)
now gives only countably many nonempty fibres. $\blacksquare$
