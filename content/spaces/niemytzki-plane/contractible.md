---
value: true
status: lean
lean: TopologyByExample.HomotopyMore.niemytzki
---
First move $(x,y)$ to $(x,y+t)$ for $0\le t\le1$, then contract the resulting image along straight segments to $(0,1)$ in the open upper half-plane. Only the first motion at a boundary point $(a,0)$ at time zero requires a check.

For a tangent disc of radius $r$ at $(a,0)$ with its point of tangency included, take the analogous input neighbourhood of radius $r/4$ and $0\le t<r/4$. Then $(x-a)^2+y^2\le ry/2$. Adding $2ty+t^2$ gives $(x-a)^2+(y+t)^2<2r(y+t)$ whenever $y+t>0$. Otherwise the image is the point of tangency itself. $\blacksquare$
