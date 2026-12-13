---
value: true
status: lean
lean: TopologyByExample.RudinManifold.locally_euclidean
---
## Proof

Each chart is continuous by the definition of the topology. It preserves
the abscissa and is strictly increasing in the absolute value of the
ordinate along each fibre, so it is injective.

To see that the charts are open maps, take a rectangle about a parameter
$(x,y)$ in a chart $f$. If $f(x,y)$ lies in $A$, choose $u<y<v$ within
the rectangle on that vertical line. The collapsed height of $f(x,y)$ lies
strictly between those of $f(x,u)$ and $f(x,v)$. For a point in any other
chart near a parameter representing $f(x,y)$, its abscissa $x'$ remains in
the horizontal interval of the rectangle, and its collapsed height remains
strictly between those of $f(x',u)$ and $f(x',v)$, by continuity. It therefore
lies in $A$, and the intermediate value theorem places it in the image of the
rectangle.

At a lower point with abscissa $x$, every chart containing that point agrees
near $x$ with $f_x$ up to an increasing homeomorphism of the vertical
parameter. Indeed, any inherited lower fibre lies inside a copied strip,
and the assertion follows by induction and composition of the coordinate
changes. Thus at these points too the inverse image of the rectangle's image
is a neighbourhood in every overlapping chart.

The resulting open copies of the square cover $M$, and each is homeomorphic
to $\mathbb{R}^2$. $\blacksquare$
