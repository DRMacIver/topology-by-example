---
name: "Countably compact regular Q-spaces are scattered"
kind: implication
hypotheses: [countably-compact, regular, every-subset-gdelta]
conclusion: scattered
status: lean
lean: TopologyByExample.EverySubsetGDelta.scattered_of_countably_compact
---
## Statement

[Countable compactness](../properties/countably-compact.md) and
[regularity](../properties/regular.md) together force a
[Q-space](../properties/every-subset-gdelta.md) to be
[scattered](../properties/scattered.md).

## Proof

Closed subspaces retain countable compactness, by adjoining their
complement to a countable open cover lifted to the whole space.
They are also regular, hence [Baire](countably-compact-regular-implies-baire.md).
They remain [Q-spaces](continuous-injections-every-subset-gdelta.md),
so their points are $G_\delta$. Thus they are
[first countable](countably-compact-regular-gdelta-points-implies-first-countable.md)
and have [countable $\pi$-character](first-countable-implies-countable-pi-character.md).
Apply the [closed subspace criterion](every-subset-gdelta-closed-criterion.md). $\blacksquare$
