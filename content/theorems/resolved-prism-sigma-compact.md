---
name: 'The nullhomotopy criterion for countable unions of compacta'
kind: general
concerns:
  properties: [sigma-compact, metrizable, contractible]
status: lean
lean: TopologyByExample.LuzinResolution.Thin.sigma_null_iff
---
## Statement

Assume the [Luzin condition](luzin-resolution-sites.md) on $E$.
For a continuous map into the [resolved prism](resolved-prism.md)
from a [$\sigma$-compact](../properties/sigma-compact.md) space,
nullhomotopy is equivalent to
[metrizability](../properties/metrizable.md) of the image.

## Proof

If the map is nullhomotopic then so is its restriction to every
member of a countable compact cover of the domain. Each of these
restrictions has [metrizable image](resolved-prism-nullhomotopy.md)
and hence meets [only countably many exceptional fibres](resolved-prism-subspaces.md).
The union of their images has the same countability property and
is therefore metrizable. Conversely, a map with metrizable image is
[nullhomotopic](resolved-prism-nullhomotopy.md) for any domain.
$\blacksquare$
