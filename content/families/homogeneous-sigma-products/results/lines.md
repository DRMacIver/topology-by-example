---
name: 'Open projections and coordinate lines'
status: lean
lean: TopologyByExample.HomogeneousSigma.projections
order: 2
---
## Statement

Each coordinate projection $\pi_j:S(X,I)\to X$ is a continuous
open surjection. For every $u\in S(X,I)$ the map
$\ell_{u,j}:X\to S(X,I)$ that replaces $u(j)$ by its argument is an
embedding with $\pi_j\ell_{u,j}=\mathrm{id}_X$.

## Proof

Changing one entry preserves countable support. Both maps are
continuous in each of their output coordinates, and projection reads
the replacement. Thus $\ell_{u,j}$ has a continuous inverse on its
image. If $u$ lies in an open set $V$, then
$\ell_{u,j}^{-1}(V)$ is an open neighbourhood of $u(j)$ contained
in $\pi_j(V)$. This proves openness. $\blacksquare$
