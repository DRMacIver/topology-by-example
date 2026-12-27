---
name: 'Stability of products of Lindelöf $\Sigma$-spaces and Lindelöf P-spaces'
kind: general
concerns: {properties: [countable-network, p-space, urysohn, lindelof]}
status: lean
lean: TopologyByExample.SigmaStability.Presented.product_countable
---
## Statement

Let $X$ admit a
[presentation by a proper map](proper-countable-network-presentations.md)
and let $H$ be a Lindelöf P-space. Every continuous image of
$X\times H$ admitting a continuous injection into a second
countable Urysohn space has a countable network.

In particular, the product of a Lindelöf $\Sigma$-group with
a Lindelöf P-group, both Hausdorff topological groups, is
$\omega$-stable. It is Tychonoff and any Tychonoff continuous
image admitting a continuous bijection onto a second countable
Tychonoff space has a countable network.

## Proof

Use [locally constant slices](p-space-weakly-lindelof-slices.md)
for the composite map into the Urysohn space, since $X$ is
Lindelöf and hence weakly Lindelöf. By injectivity the slices
of the original map are locally constant too. Countably many
suffice by Lindelöfness of $H$. As in the
[network argument for products](lindelof-p-product-networks.md),
use the [network lemma](proper-maps-image-networks.md) on each
of these slices and take the union. A second countable Urysohn
space is Hausdorff and has a countable network.

For groups, use the
[proper map for a Lindelöf $\Sigma$-space](lindelof-sigma-proper-map.md).
Hausdorff topological groups are Tychonoff, as is their product,
and every Tychonoff space is Urysohn. $\blacksquare$
