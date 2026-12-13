---
value: false
status: lean
lean: TopologyByExample.InfiniteCage.not_fixedPointProperty
---
Send $(x,y,z)$ to
$$\left(\frac{x}{1+x},\,y+2,\,\frac{zy}{(1+x)^2(y+2)}\right).$$
This is continuous since $x,y\ge 0$, and the second coordinate increases.
The map takes $A_n$ into $A_{n+1}$ and $B_n$ into $B_{n+1}$.
On $C_n$ we have $y=2n$ and $z=x(1/n-x)$. Writing $u=x/(1+x)$, we
get $0\le u\le 1/(n+1)$ and the new third coordinate is
$u(1/(n+1)-u)$, placing the image in $C_{n+1}$. $\blacksquare$
