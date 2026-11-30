---
name: Continuous images of spaces with the countable chain condition satisfy it
kind: general
status: lean
lean: TopologyByExample.ccc_of_continuous_surjective
concerns:
  properties: [countable-chain-condition]
---
## Statement

Let $f : X \to Y$ be a continuous surjection. If $X$ satisfies the
[countable chain condition](../properties/countable-chain-condition.md), then so
does $Y$.

## Proof

Let $\mathcal{S}$ be a family of pairwise disjoint nonempty open subsets of $Y$.
For $S \in \mathcal{S}$ the preimage $f^{-1}(S)$ is open, since $f$ is
continuous, and nonempty, since $f$ is surjective. Preimages of disjoint sets are
disjoint, so the sets $f^{-1}(S)$, $S \in \mathcal{S}$, are pairwise disjoint
nonempty open subsets of $X$, and the map $S \mapsto f^{-1}(S)$ is injective on
$\mathcal{S}$: if $S \ne S'$, then $f^{-1}(S)$ and $f^{-1}(S')$ are disjoint and
nonempty, hence different. By the countable chain condition for $X$ the family
of preimages is countable, so $\mathcal{S}$ is countable. $\blacksquare$
