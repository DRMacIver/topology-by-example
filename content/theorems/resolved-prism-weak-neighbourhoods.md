---
name: 'Weakly contractible neighbourhoods in a prism resolved at Luzin sites'
kind: general
concerns:
  properties: [weakly-contractible, locally-simply-connected]
status: lean
lean: TopologyByExample.LuzinResolution.Thin.localWeak
---
## Statement

If $E$ satisfies the [Luzin condition](luzin-resolution-sites.md),
the [resolved prism](resolved-prism.md) has a basis of
[weakly contractible](../properties/weakly-contractible.md)
open sets.

## Proof

Use the [neighbourhoods](resolved-prism-positive-neighbourhoods.md)
$U$ for which the positive part contracts in $U$. A continuous map
from any sphere to $U$ meets
[only countably many exceptional fibres](resolved-prism-second-countable-images.md),
since the sphere is compact and second countable.
[Move its image](resolved-prism-moving-images.md) into the positive
part and then apply the contraction. This works also for the
two-point sphere $S^0$, giving path connectedness. $\blacksquare$
