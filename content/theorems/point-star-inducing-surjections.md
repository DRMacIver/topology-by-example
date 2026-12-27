---
name: 'Point selections for stars under inducing surjections'
kind: general
concerns:
  properties: [strongly-star-compact, strongly-star-lindelof]
status: lean
lean: TopologyByExample.StarCover.PointStar.induced_iff
---
## Statement

Let $f:X\to Y$ be a surjection under which the open sets in $X$ are
exactly the preimages of open sets in $Y$. For each of the properties
[strongly star-compact](../properties/strongly-star-compact.md)
or [strongly star-Lindelöf](../properties/strongly-star-lindelof.md),
$X$ has that property if and only if $Y$ does.

## Proof

*From $X$ to $Y$.* Apply [preservation by continuous surjections](point-star-continuous-images.md).

*From $Y$ to $X$.* Write an open cover of $X$ as the preimages of open
sets in $Y$. These form a cover by surjectivity. Take a finite or
countable set in $Y$ with full star and choose one preimage of each
point. A cover member containing $f(x)$ and a selected point pulls back
to a cover member containing $x$ and the corresponding chosen preimage. $\blacksquare$
