---
name: "Locally compact Hausdorff Q-spaces are scattered"
kind: implication
hypotheses: [weakly-locally-compact, t2, every-subset-gdelta]
conclusion: scattered
status: lean
lean: TopologyByExample.EverySubsetGDelta.scattered_of_weakly_locally_compact
---
## Statement

[Weak local compactness](../properties/weakly-locally-compact.md) and the
[Hausdorff property](../properties/t2.md) together force a
[Q-space](../properties/every-subset-gdelta.md) to be
[scattered](../properties/scattered.md).

## Proof

Closed subspaces retain weak local compactness by intersecting
compact neighbourhoods with the subspace. They are Hausdorff,
hence [regular](t2-weakly-locally-compact-implies-regular.md)
and [Baire](regular-weakly-locally-compact-implies-baire.md).
They remain [Q-spaces](continuous-injections-every-subset-gdelta.md),
so their points are $G_\delta$. Thus they are
[first countable](weakly-locally-compact-t2-gdelta-points-implies-first-countable.md)
and have [countable $\pi$-character](first-countable-implies-countable-pi-character.md).
Apply the [closed subspace criterion](every-subset-gdelta-closed-criterion.md). $\blacksquare$
