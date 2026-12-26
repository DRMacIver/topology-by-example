---
name: Compact components under submetacompactness or the meta-Lindelöf property
kind: general
concerns:
  properties: [extremally-disconnected, countably-paracompact, submetacompact, meta-lindelof, compact]
status: lean
lean: TopologyByExample.BaireComponents.compact_component
---
## Statement

If an [extremally disconnected](../properties/extremally-disconnected.md)
[countably paracompact](../properties/countably-paracompact.md) space $X$
is [submetacompact](../properties/submetacompact.md) or
[meta-Lindelöf](../properties/meta-lindelof.md), then every component of $X$ is compact.

## Proof

Each component is closed and
[countably compact](extremally-disconnected-countably-paracompact-components.md).
The compactness arguments for
[countably compact submetacompact spaces](countably-compact-submetacompact-implies-compact.md)
and [countably compact meta-Lindelöf spaces](countably-compact-meta-lindelof-implies-compact.md)
both apply to any closed countably compact subset of a space with the respective
covering property. Applying the appropriate argument to each component gives
the result. $\blacksquare$
