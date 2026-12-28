---
name: 'Point selections for stars under continuous surjections'
kind: general
concerns:
  properties: [strongly-star-compact, strongly-star-lindelof]
status: lean
lean: TopologyByExample.StarCover.PointStar.image
---
## Statement

Let $f:X\to Y$ be a continuous surjection. If $X$ is
[strongly star-compact](../properties/strongly-star-compact.md)
or [strongly star-Lindelöf](../properties/strongly-star-lindelof.md),
then $Y$ has the same property.

## Proof

Pull an open cover of $Y$ back to $X$ and choose a finite or countable
set $A$ with full star there. Given $y\in Y$, a preimage $x$ of $y$
belongs to some pulled-back set meeting $A$. The corresponding cover
member contains $y$ and meets $f[A]$. $\blacksquare$
