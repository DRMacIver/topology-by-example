---
name: 'Networks on continuous images of strategically Menger spaces'
kind: general
concerns: {properties: [strategically-menger, regular, countable-network, t2]}
status: lean
lean: TopologyByExample.MengerStability.image_network
---
## Statement

Let $X$ be regular and [strategically Menger](../properties/strategically-menger.md).
Suppose $f:X\to Y$ is a continuous surjection and $g:Y\to Z$
an injection into a Hausdorff space. If $g\circ f$ is continuous,
the network weight of $Y$ is at most the network weight of $Z$.

## Proof

Put $h=g\circ f$. Take a network $\mathcal N$ of $Z$ of size
at most its network weight $\kappa$. Use the
[compact image cover](menger-compact-image-cover.md) for $h$.
By injectivity of $g$, the sets $f[K]$ for the resulting at
most $\kappa$ compact sets $K$ cover $Y$.

The sets $f[K]\cap g^{-1}(N)$ with $N\in\mathcal N$ form a network.
Indeed, if $y\in f[K]$ and $U$ is open about $y$, the compact set
$h[K\setminus f^{-1}(U)]$ is closed and misses $g(y)$. Choose
$N$ containing $g(y)$ and disjoint from this compact set. The
corresponding member contains $y$ and lies in $U$. There are
at most $\kappa$ such members. $\blacksquare$
