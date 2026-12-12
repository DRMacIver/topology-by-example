---
value: false
status: lean
lean: TopologyByExample.NestedRectangles.not_connectedQuasicomponents
---
The points $(1,0)$ and $(-1,0)$ belong to the same quasicomponent. Indeed, any clopen neighbourhood of $(1,0)$ contains $(k/(k+1),0)$ for all sufficiently large $k$. It then contains $(-k/(k+1),0)$ for those $k$, since the two points are joined along the sides and top of $R_k$. Closedness gives $(-1,0)$ in the neighbourhood as well.

The two points lie in distinct components. The continuous function
$$f(x,y)=\max\left\{|x|,\frac{|y|}{1+|y|}\right\}$$
takes the value $k/(k+1)$ on $R_k$ and $1$ on the two lines. Its image is countable, so it is constant on every connected set. A connected set containing both points would have to meet the axis $x=0$ by continuity of the first coordinate. But $f(0,y)<1$ for every $y$. $\blacksquare$
