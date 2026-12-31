---
name: Ambient approximation of arcs outside a segment and its endpoint boxes
kind: general
concerns: {properties: [compact, locally-n-euclidean]}
status: lean
lean: TopologyByExample.FixedPointIndex.ChartStrip.ambient_limit
---
## Statement

Let $X$ be a [compact](../properties/compact.md) metric space
such that every point is the image of zero under an open embedding
$\mathbb R^{2+n}\to X$, for a fixed $n\ge2$. Fix a chart
$e\colon E=\mathbb R\times\mathbb R\times\mathbb R^n\to X$
and use the maximum norm in $E$.

Let $B$ be the segment from $p=(0,0,0)$ to $q=(1,0,0)$.
Fix $0<r<1/4$ and let $F$ be a finite set outside the closed
balls of radius $r$ about $p$ and $q$. Put
$$
O=e\bigl(E\setminus(B\cup F\cup\overline B(p,r)\cup\overline B(q,r))\bigr).
$$
Let $b,c\colon I=[0,1]\to e(E)$ be continuous, with $b$ an
embedding on [chart lines](manifold-small-isotopy-match.md).
Suppose for some $s<t$ in $I$ that $b=c$ on $[0,s]\cup[t,1]$
and that $b$ and $c$ both map $[s,t]$ into $O$.

Then for every $\varepsilon>0$ there is an isotopy $H_\tau$ of
$X$ from the identity fixing $X\setminus O$ pointwise with
$$
d(H_1(b(u)),c(u))<\varepsilon\qquad(u\in I).
$$
Each $H_\tau$ is a homeomorphism, and both $H_\tau(x)$ and
$H_\tau^{-1}(x)$ are continuous in $(\tau,x)$.

## Proof

*Avoiding the segment and the finite set.* Work in the coordinates
of $e$. Interpolate linearly from $b$ to $c$, using the first
parameter of $I^2$ for time. We modify this square on
$A=I\times[s,t]$, keeping the original values on
$$
Q=(\{0,1\}\times I)\cup(I\times([0,s]\cup[t,1])).
$$
On $A\cap Q$ the square already misses all the obstacles, since
the tracks at $s$ and $t$ are constant.

First make the image of $A$ miss $B$. The
[relative approximation of a square](manifold-relative-arc-match.md)
works here since the dimension is at least four. More explicitly,
approximate the square by an affine map on each triangle of a fine
triangulation. A small translation makes the triangles miss the
whole line of $B$, since each triangle rules out translations in
an affine subspace of dimension at most three. Blend this map with
the original one by a continuous weight which is one on a closed
neighbourhood of the original contacts in $A$ and zero on $Q$.
On the rest of $A$ the original map has a positive margin from $B$
if the neighbourhood is chosen first, so sufficiently close
approximation preserves avoidance there.

Repeat for each point of $F$, using the same argument for a
singleton in place of the segment. Compactness of $A$ allows each
new perturbation to preserve all previous avoidances.

*Avoiding the endpoint boxes.* Choose $r<R<1/2$ so close to $r$
that $F$ and the image of $A\cap Q$ still lie outside both closed
balls of radius $R$. On $A$ push away from $p$ by the map
$$
x\longmapsto p+\max\{1,R/\|x-p\|\}(x-p).
$$
This is continuous off $p$ and sends points inside the ball to its
sphere. No point off $B$ can land on $B$, since the original point
lies between $p$ and its image and $B$ is convex. No point can move
onto $F$ by the choice of $R$.

Repeat about $q$. Since the two larger balls are disjoint, this
preserves avoidance of the first box. Both pushes fix the image
of $A\cap Q$, so the new formula on $A$ and the old one on $Q$
paste continuously. Returning through $e$ gives a homotopy from
$b$ to $c$ whose nonconstant tracks all lie in a compact subset
of $O$, namely the image of $A$. The
[ambient approximation along a homotopy](manifold-homotopy-on-lines.md)
now gives the required isotopy. $\blacksquare$
