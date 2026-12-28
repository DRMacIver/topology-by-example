---
value: true
status: lean
lean: TopologyByExample.CWOctagon.Octagon.fixed
---
We construct charts of dimension six. In the transverse planes
below, finitely many triangular sectors meet along successive rays
in a single cycle. Such a union is a disk. Give sector $j$ of $m$
the angular interval from $j/m$ to $(j+1)/m$ turns and use the
sum of its two axial coordinates as radius. This identifies the
closed fan with a closed disk by a continuous bijection between
compact Hausdorff spaces.

*The surface $F$.* The interiors of the annuli are already locally
Euclidean. On an open graph edge there is one half-disk from each
of the two incident annuli. At a graph vertex split each annulus
into two squares along the two circle vertices. Each square
contributes a sector. Around the vertex, cross from the first
semicircle of annulus $i$ to its second semicircle and then along
their common graph edge from that second semicircle to the first
of annulus $i+1$. The six sectors form one cycle. Thus $F$ has
charts of dimension two.

*Page interiors.* Call the cylinder height measured from $K_b$
towards the face $h$. At $0<h<1$ the local product is immediate.
Away from the cores, $a_b$ has exactly two sheets over $K_b$.
They are the copies of the graph together with the first and last
thirds of the annuli, excluding the edges of those bands mapping
to cores. On each sheet the inverse on a spoke uses $t=u/3$ or
$t=1-u/3$. These formulas agree with the inverse on the graph.
Both sheets are open in $F$, so the base has plane charts, and
the two signs of $h$ in the two sheets give a third coordinate.

At core $i$ let $p=p_i^b$, $q=q_i$. Take a short angular arc of
the core with real coordinate $\theta$. The spokes over this
arc have angles $(\theta-qj)/p$ for $j=0,\ldots,p-1$.
Let $r$ be the distance parameter from the core along such a spoke.
Over a middle third put $r=0$, since the whole band maps to the
core. At a small fixed value $R>0$ of $h+r$, follow these three
intervals for each $j$ in order.

1. In the first third use angle $(\theta-qj)/p$ and increase $h$
   from $0$ to $R$ while $r$ decreases from $R$ to $0$.
2. Keep $h=R$ and traverse the middle third with parameter
   $u$ from $0$ to $1$, using angle $(\theta-q(j+u))/p$.
3. In the last third use angle $(\theta-q(j+1))/p$ and decrease
   $h$ to $0$ while $r$ increases to $R$.

The first two seams are the boundaries between thirds.
The third seam is the next spoke at height zero. Since $q=\pm1$,
these $3p$ intervals make one cycle. Indeed, at positive $h$
the surface point determines the annular band and angle, with
the indicated identifications at seams. At $h=0$ and $R>0$
each spoke identifies exactly the two sectors there. At $R=0$ all angles project to $\theta$ on the core.
Thus the local model is an arc times a disk. The parametrisation
is continuous also at $R=0$, by using the original middle third
at every radius and collapsing its image at height zero.

For this construction one can use a closed subarc and $R\le 3/4$.
The product parametrisation then induces a homeomorphism onto its
image by compactness. Its image contains a neighbourhood at each
interior point of the subarc. In the finitely many closed prisms
parametrising the page, every preimage satisfies $h+r<3/4$ and
has core angle in the open subarc. These are open conditions in
each prism, and all points satisfying them are covered by the
three intervals just described. The map from the compact union
of prisms is closed, so the complement of those neighbourhoods
has closed image missing the given point.

*The products.* Write $t$ and $u$ for the heights measured from
the faces of the left and right pages respectively. The double $D$
has three-dimensional charts, since the two collars along its
common $F$ give opposite signs of one coordinate. At $t>0$ in
$X$, a neighbourhood lies in a left page interior times $D$.
The identification by $\tau^c$ just changes the parameter on that
page. At $t=0$, $u>0$, the right page $R_{ad}$ is fixed locally.
For each left type $b$ there is one adjacent label $(b,c)$,
given by $c=d$ if $a=0$ and $c=d+b$ if $a=1$. The two collars
again give a signed coordinate. This gives dimensions $3+3$
and $2+3+1$ respectively.

At $t=u=0$ the common face is $F\times F$. Index a sector by
its left label $bc$ and its right type $a$. Following the rays
$t=0$ and $u=0$ in turn gives the cycle
$$
(00,0),(00,1),(11,1),(11,0),(01,0),(01,1),(10,1),(10,0).
$$
For $t+u<3/4$ both surface coordinates are unchanged across
each seam. At $u=0<t$ the left label determines the common ray,
and at $t=0<u$ the right label determines it. Positive $t,u$
determine an interior point of a single sector once the page
labels and surface coordinates are fixed. Thus the transverse
disk has eight sectors. As on the cores, the closed fan gives
a homeomorphism onto its image by compactness, and the strict
bound on $t+u$ holds on a neighbourhood by the quotient topology.
The product with the two surface charts gives dimension $2+2+2$.
$\blacksquare$
