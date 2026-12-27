---
name: 'Selections of cover members for stars under continuous surjections'
kind: general
concerns:
  properties: [star-compact, star-lindelof]
status: lean
lean: TopologyByExample.StarCover.FamilyStar.image
---
## Statement

Let $f:X\to Y$ be a continuous surjection. If $X$ is
[star-compact](../properties/star-compact.md)
or [star-Lindelöf](../properties/star-lindelof.md),
then $Y$ has the same property.

## Proof

Pull an open cover of $Y$ back to $X$. Make the finite or countable
selection in this cover and take the corresponding members in $Y$.
A preimage of each $y\in Y$ belongs to a pulled-back set meeting some
selected preimage. Mapping a point of intersection forward shows
that the corresponding member through $y$ meets the selection in $Y$. $\blacksquare$
