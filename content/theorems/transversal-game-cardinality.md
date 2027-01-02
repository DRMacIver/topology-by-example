---
name: 'When the hereditary realcompactness test follows on a $k_{\omega,3}$-space'
kind: general
concerns:
  properties: [hereditarily-paracompact, k-omega-3-space, hereditarily-realcompact, strategically-k-menger, below-measurable, partial-transversal-dichotomy]
status: lean
lean: TopologyByExample.Alpha.Transversal.realcompact_game_iff
---
## Statement

Let $X$ be a [hereditarily paracompact](../properties/hereditarily-paracompact.md)
[$k_{\omega,3}$-space](../properties/k-omega-3-space.md).
Then $X$ is both [hereditarily realcompact](../properties/hereditarily-realcompact.md)
and [strategically $k$-Menger](../properties/strategically-k-menger.md)
if and only if its cardinality is
[below every measurable cardinal](../properties/below-measurable.md).

## Proof

The compact exhaustion gives
[Hausdorffness](k-omega-3-space-implies-t2.md). Forgetting the
Hausdorff requirement on the stages gives the
[$k_{\omega,1}$ property](k-omega-3-space-implies-k-omega-1-space.md),
hence [hemicompactness](k-omega-1-space-implies-hemicompact.md).
The second player can cover the next compact set of a cofinal list
on each turn. This wins the game.

The cardinal bound gives [hereditary realcompactness](hereditarily-paracompact-t2-below-measurable-implies-hereditarily-realcompact.md)
by hereditary paracompactness and Hausdorffness. Conversely, hereditary
realcompactness always [implies the cardinal bound](hereditarily-realcompact-implies-below-measurable.md). $\blacksquare$
