---
name: Open subspaces of spaces with the countable chain condition satisfy it
kind: general
status: lean
lean: TopologyByExample.ccc_of_isOpenEmbedding
concerns:
  properties: [countable-chain-condition]
---
## Statement

Let $f : X \to Y$ be an *open embedding*: a homeomorphism of $X$ onto an open
subset of $Y$. If $Y$ satisfies the
[countable chain condition](../properties/countable-chain-condition.md), then so
does $X$.

## Proof

Let $\mathcal{S}$ be a family of pairwise disjoint nonempty open subsets of $X$.
For $S \in \mathcal{S}$ the image $f(S)$ is open in $f(X)$, as $f$ is a
homeomorphism onto $f(X)$, hence open in $Y$, as $f(X)$ is open; and it is
nonempty. Since $f$ is injective, images of disjoint sets are disjoint, so the
sets $f(S)$, $S \in \mathcal{S}$, are pairwise disjoint nonempty open subsets of
$Y$, and $S \mapsto f(S)$ is injective. By the countable chain condition for $Y$
the family of images is countable, so $\mathcal{S}$ is countable.
$\blacksquare$

Applied to the inclusion of an open subset $O \subseteq Y$, this shows that every
open subspace of a space with the countable chain condition satisfies it.
