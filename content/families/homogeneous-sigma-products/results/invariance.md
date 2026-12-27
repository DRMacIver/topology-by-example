---
name: 'A countable sector preserved by a self-map'
status: lean
lean: TopologyByExample.HomogeneousSigma.invariant
order: 7
when: [separable]
---
## Statement

Suppose $X$ is separable. For every continuous
$f:S(X,I)\to S(X,I)$ there is a countable $C\subseteq A$
such that $f$ maps the sector on $C$ into itself.

## Proof

Begin with $C_0=\varnothing$. Once $C_n$ is chosen, its sector
is a [copy of $X^{C_n}$](sectors.md), which is separable since
the product has only countably many factors. Its image under $f$
lies in a [countable sector](separable-images.md). Adjoin the
coordinates of that sector to $C_n$ to get $C_{n+1}$.

Let $C=\bigcup_n C_n$. Each tuple supported in $C$ is the limit
of the tuples obtained by keeping only its entries on $C_n$ and
using the base elsewhere. Indeed every coordinate is eventually
correct. The images of the approximating tuples lie in the closed
sector on $C$, so the image of the limit also lies there. $\blacksquare$
