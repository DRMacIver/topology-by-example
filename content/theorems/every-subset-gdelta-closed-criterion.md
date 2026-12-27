---
name: "Scatteredness from closed subspaces of a Q-space"
kind: general
concerns: {properties: [every-subset-gdelta, countable-pi-character, baire, scattered]}
status: lean
lean: TopologyByExample.EverySubsetGDelta.scattered
---
## Statement

Let $X$ be a [Q-space](../properties/every-subset-gdelta.md).
If every closed subspace is [Baire](../properties/baire.md) and has
[countable $\pi$-character](../properties/countable-pi-character.md),
then $X$ is [scattered](../properties/scattered.md).

## Proof

For any nonempty $A\subseteq X$ the closure $\overline A$ is
[again a Q-space](continuous-injections-every-subset-gdelta.md).
Being Baire, it is [Volterra](baire-implies-volterra.md) and hence
[weakly Volterra](volterra-nonempty-implies-weakly-volterra.md).
It therefore has an [isolated point](every-subset-gdelta-countable-pi-character-weakly-volterra-imply-isolated.md).
That point belongs to the dense subset $A$ and remains isolated in $A$. $\blacksquare$
