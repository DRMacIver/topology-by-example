---
name: 'A space is homotopy equivalent to its Kolmogorov quotient'
kind: general
concerns:
  properties: [t0, zero-dimensional]
status: lean
lean: TopologyByExample.LocalHomotopy.separationEquiv
---
## Statement

Every space $X$ is homotopy equivalent to its Kolmogorov quotient,
obtained by identifying topologically indistinguishable points.

## Proof

Let $q$ be the quotient map and choose a section $s$. Every open
subset of $X$ is saturated for $q$, so its image is open and coincides
with its inverse image under $s$. Thus $s$ is continuous. We have
$qs=1$ and $sq(x)$ belongs to exactly the same open sets as $x$.
The homotopy taking the value $sq(x)$ at time zero and $x$ at all
positive times is continuous, since the inverse image of any open
set $U$ is $U\times[0,1]$. $\blacksquare$
