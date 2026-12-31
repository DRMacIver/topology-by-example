---
name: 'Metrizable subspaces of a resolved prism'
kind: general
concerns:
  properties: [countable-network, second-countable, metrizable, hereditarily-separable]
status: lean
lean: TopologyByExample.LuzinResolution.Thin.sites_metrizable_iff
---
## Statement

For sites satisfying the [Luzin condition](luzin-resolution-sites.md),
a subspace $K$ of the [resolved prism](resolved-prism.md) is
[metrizable](../properties/metrizable.md) if and only if it meets
only countably many exceptional fibres. These conditions are also
equivalent to [second countability](../properties/second-countable.md)
and to having a [countable network](../properties/countable-network.md).

## Proof

If $K$ meets only countably many exceptional fibres, the
[embedding by countably many coordinates](resolved-prism-countable-coordinates.md)
makes it metrizable and second countable. Every metrizable
subspace is separable by
[hereditary separability](resolved-prism-hereditary-separability.md),
hence second countable. A countable basis is a countable network.
Finally, apply the [network argument](resolved-prism-second-countable-images.md)
to the inclusion of $K$. $\blacksquare$
