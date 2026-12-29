---
name: Separating a loop from its image after accelerating along an arc
kind: general
concerns: {properties: [locally-n-euclidean, homeomorphism-fixed-point-property, compact]}
status: lean
lean: TopologyByExample.FixedPointIndex.Cancellation.Three.Tent.free_loop
---
## Statement

Let $f$ be a homeomorphism of a locally compact metric space $X$.
Use an open embedding $e\colon\mathbb R^3\to X$ to write
$(s,w,z)$ for $e(s,w,z)$. Put $C(s)=(s,0,0)$. On the unit interval
consider the arc
$$
 B(s)=(s,0,l(s))
$$
where $l\colon\mathbb R\to\mathbb R$ is continuous, positive on
$(a,b)$ and zero elsewhere, with $0<a<b<1$. Suppose the strip
between these two arcs lies in an open set $O$, and the only fixed
points of $f$ in $O$ are $C(0),C(1)$. Suppose $f$ carries $C$ to
$B$ with strictly forward motion in the first coordinate,
$$
 f(C(s))=B(\tau(s)),\qquad
 \tau\colon[0,1]\to[0,1],\qquad \tau(s)>s\quad(0<s<1).
$$

For any $0<c\le a$ and $b<v<1$, there are isotopies $P_t,Q_t$
from the identity, supported in compact subsets of
$O\setminus\{C(0),C(1)\}$, with the following properties.

* $P_1$ sends $C(s)$ to $C(\rho(s))$, with $\rho(s)\ge s$
  and $\rho(s)\ge v$ for $s\ge c$.
* Both $fP_1$ and $g=Q_1 fP_1$ have exactly the fixed points of
  $f$. The map $g$ still carries $C$ to $B$ with strictly forward
  motion on the interior. It takes $C([c,1])$ into $C((b,1])$.
* The loop $C([a,b])\cup B([a,b])$ has an open neighbourhood
  $U\subseteq O\setminus\{C(0),C(1)\}$ with $g(U)\cap U=\varnothing$.

## Proof

Choose an increasing piecewise linear homeomorphism $\rho$ of the
real line, equal to the identity off a compact subinterval
$[u,w]\subset(0,1)$ with $u<c<v<w$, taking $c$ to $v$ and moving
no point backwards. Interpolate linearly on each side of $c$.

On $C([u,w])$, the map $f$ takes values in the chart and strictly
increases the first coordinate. By compactness this holds on some
closed tube over $[u,w]$ inside $O$ missing both fixed points.
For a continuous cutoff $\theta$ equal to one at zero and
vanishing outside the transverse radius of the tube, with values
in $[0,1]$, take
$$
 P_t(s,y)=\bigl(s+t\theta(y)(\rho(s)-s),y\bigr),
 \qquad y\in\mathbb R^2.
$$
Each line map is increasing and onto. The family defines an
isotopy by compactness of its support, extending by the identity
outside the chart. The tube is invariant under $P_t$, so $fP_1$
strictly increases the first coordinate there. Its fixed set is
unchanged. Moreover $fP_1$ takes $C([c,1])$ past $b$.

Write $L$ for the loop and $h=fP_1$. The intersection $h(L)\cap L$
misses $h(C([0,1]))$. Indeed, by injectivity a point in all three
sets would have to come from $L\cap C([0,1])=C([a,b])$, whose
image is already past $b$.

Choose a neighbourhood of $h(L)\cap L$ with compact closure in
$O$ missing the fixed points and the image of the axis interval.
The two parts of $L$ lie on chart lines, using the shear adding
$l(s)$ to the last coordinate for the graph. By
[separation of chart lines](three-dimensional-chart-lines.md)
an arbitrarily small isotopy $Q_t$ in the chosen neighbourhood
moves $h(L)$ off $L$. Apply this to the four pairs of arcs in
turn, carrying along the charts of the moving arcs and keeping
each successive motion small enough to preserve the separations
already obtained between compact sets.
Take the total displacement smaller than the
minimum of $d(y,h^{-1}(y))$ on the closure when nonempty.
Then $Q_1h$ has the same fixed points as $h$ and agrees with it
on the axis interval. Compactness of $L$ gives the stated open
neighbourhood. $\blacksquare$
