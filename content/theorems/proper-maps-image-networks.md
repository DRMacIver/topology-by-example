---
name: 'Networks on images of spaces admitting a proper map'
kind: general
concerns: {properties: [countable-network]}
status: lean
lean: TopologyByExample.SigmaStability.network_on
---
## Statement

Let $\kappa$ be an infinite cardinal. Suppose that $p:F\to M$
is proper and $g:F\to Y$ continuous. Suppose also that
$i:Y\to Z$ is injective, $i\circ g$ is continuous and $Z$
is Hausdorff. If $M$ and $Z$ have networks of size at most
$\kappa$, there are at most $\kappa$ subsets of $Y$ forming
a network at all points of $g[F]$.

## Proof

The map $h=(p,i\circ g):F\to M\times Z$ is proper.
Indeed, its graph construction first embeds $F$ as the closed
graph of $i\circ g$ in $F\times Z$, then applies $p\times
\operatorname{id}_Z$. This product map is proper since proper
maps are preserved under taking products with identity maps.

Let $\mathcal N$ be a network for $M\times Z$ obtained by
taking products of network members. Use the sets
$g[h^{-1}(N)]$ for $N\in\mathcal N$.
If $g(t)\in U$ with $U$ open in $Y$, then
$h(t)\notin h[F\setminus g^{-1}(U)]$ by injectivity of $i$.
The latter image is closed. Take $N$ containing $h(t)$ and
missing that image. Then $g(t)\in g[h^{-1}(N)]\subseteq U$. $\blacksquare$
