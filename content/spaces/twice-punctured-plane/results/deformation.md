---
name: 'A straight deformation onto two tangent circles'
status: lean
lean: TopologyByExample.TwoPunctures.deformation
order: 10
---
## Statement

The two circles of radius $1/2$ centred on the missing points
form a strong deformation retract of $P$.

## Proof

Use the coordinate $w=2(z+1)$ to the left of the common tangent
and $w=-2z$ to its right. On each side we have $w=x+iy$ with $x\le1$,
and the punctures in these coordinates are $0$ and $2$.

Put $r=\sqrt{2(1-x)}$. Replace $y$ by the nearest point $y'$ of
$[-r,r]$, then send $w$ to $(x+iy')/|x+iy'|$. The scalar product
$x^2+yy'$ is positive. Indeed $yy'\ge0$, and when $x=0$ both $y$
and $y'$ have the same nonzero sign. The segment to the image
therefore misses zero and stays in $x\le1$, missing the other puncture too.

On the unit circle, $y^2=(1-x)(1+x)\le r^2$, so the map fixes it.
On $x=1$ the image is $1$, representing the point of tangency in both
charts. The two straight-line homotopies thus agree along the tangent. $\blacksquare$
