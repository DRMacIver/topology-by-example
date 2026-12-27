---
name: 'Point selections under a map continuous near a closed set'
kind: general
concerns:
  properties: [strongly-star-compact, strongly-star-lindelof]
status: lean
lean: TopologyByExample.StarCover.PointStar.of_closed
---
## Statement

Let $S$ be closed in $X$ and $U$ an open neighbourhood of $S$.
Suppose $f:X\to Y$ is continuous on $U$ and $f[S]=Y$.
If $X$ is [strongly star-compact](../properties/strongly-star-compact.md)
or [strongly star-Lindelöf](../properties/strongly-star-lindelof.md),
then $Y$ has the same property.

## Proof

For an open cover $\mathcal W$ of $Y$, take the cover of $X$ by
$X\setminus S$ and the open sets $U\cap f^{-1}[W]$ for $W\in\mathcal W$.
Take a finite or countable set $A$ with full star in this cover.
For $y\in Y$ choose $x\in S$ with $f(x)=y$. A member containing $x$
and meeting $A$ must be of the second kind, so the corresponding $W$
contains $y$ and meets $f[A]$. $\blacksquare$
