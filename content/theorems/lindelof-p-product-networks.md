---
name: 'Networks on images of a product with a Lindelöf P-space'
kind: general
concerns: {properties: [countable-network, p-space, gdelta-diagonal, lindelof]}
status: lean
lean: TopologyByExample.SigmaStability.Presented.product_bound
---
## Statement

Let $X$ admit a
[presentation by a proper map](proper-countable-network-presentations.md)
and let $H$ be a Lindelöf P-space. Let $\kappa$ be infinite.
Suppose $f:X\times H\to Y$ is continuous and onto and
$i:Y\to Z$ is a continuous injection into a Hausdorff space
with a $G_\delta$ diagonal and a network of size at most $\kappa$.
Then $Y$ has a network of size at most $\kappa$.

## Proof

The space $X$ is Lindelöf. By
[local constancy](p-space-constant-slices.md) applied to $i\circ f$,
and injectivity of $i$, each $h$ has a neighbourhood throughout
which $f(-,h)$ is unchanged. These neighbourhoods have a
countable subcover, so countably many slices already cover $Y$.

Write $X$ as the continuous image of $g:F\to X$ where $F$
admits a proper map to a space with a countable network.
For each retained $h$ apply the
[network lemma](proper-maps-image-networks.md) to
$t\mapsto f(g(t),h)$. The union of the resulting families is a
network for $Y$ of size at most $\kappa$. $\blacksquare$
