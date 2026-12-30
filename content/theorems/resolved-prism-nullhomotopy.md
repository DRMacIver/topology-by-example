---
name: 'A nullhomotopy criterion for maps to a resolved prism'
kind: general
concerns:
  properties: [pseudocompact, metrizable, countable-network, contractible]
status: lean
lean: TopologyByExample.LuzinResolution.Thin.null_iff_metrizable
---
## Statement

Assume the [Luzin condition](luzin-resolution-sites.md) on $E$.
A continuous map $f:M\to X_E$ into the
[resolved prism](resolved-prism.md) from a
[pseudocompact](../properties/pseudocompact.md) space $M$ is
nullhomotopic if and only if its image is
[metrizable](../properties/metrizable.md).

The implication from metrizable image to nullhomotopy holds
for arbitrary domains. In particular every map from a space
with a [countable network](../properties/countable-network.md)
is nullhomotopic.

## Proof

The image is metrizable exactly when it
[meets only countably many exceptional fibres](resolved-prism-subspaces.md).
This is automatic for a domain with a
[countable network](resolved-prism-second-countable-images.md).
Whenever this countability condition holds,
[move the map to positive height](resolved-prism-moving-images.md).
There it contracts by lifting the straight segments in the prism
to $(0,0,1)$.

Now suppose $M$ is pseudocompact and $f$ is homotopic to a
constant map. By [stability of fibres](resolved-prism-stability.md),
apart from countably many sites, a path of this homotopy starting
in $F_x$ ends in $F_x$. The constant final value belongs to at
most one exceptional fibre. Thus $f[M]$ meets only countably
many such fibres. $\blacksquare$
