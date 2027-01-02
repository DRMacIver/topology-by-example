---
value: true
status: lean
lean: TopologyByExample.RationalLinePlane.countableHomeomorphismGroup
---
We show that homeomorphisms map lines onto lines, and that a homeomorphism that fixes the four points
$$
(0,0),\ (1,0),\ (0,1),\ (1,1)
$$
is the identity. Then two homeomorphisms that agree at these points are equal, and there are only
countably many choices for the four values.

*Homeomorphisms map lines onto lines.* Let $g$ be a homeomorphism and $l$ a line.

- Some line $m$ meets $g(l)$ in infinitely many points. Otherwise choose $p\in l$. The set
  $g(l\setminus\{p\})$ meets every line in a finite set, so it is closed, and $l\setminus\{p\}$ is closed as well. Its
  complement is an open set that meets $l$ in exactly one point, which is impossible as $l$ is infinite.
- We have $g(l)\subseteq m$. Otherwise the complement of the closed set $g^{-1}(m)$ is an open set that meets
  $l$, so it contains all but finitely many points of $l$. This contradicts the choice of $m$.
- By the same argument $g^{-1}(m)$ is contained in a line. This line contains $l$, so it is $l$, and $g(l)=m$.

*Four fixed points.* Let $g$ fix the four points. It maps the coordinate axes and the diagonal $x=y$ onto
themselves. Two lines are parallel if they are equal or disjoint, so $g$ preserves parallelism. So it
permutes the vertical lines, the horizontal lines and the lines parallel to the diagonal. Hence there are functions
$f,k:\mathbb Q\to\mathbb Q$ with $g(x,y)=(f(x),k(y))$, and $f(x)-k(y)$ depends only on $x-y$. As $k(0)=0$, this gives
$$
f(x)-k(y)=f(x-y).
$$
For $x=y$ we get $f=k$, since $f(0)=0$. So $f$ is additive, and $f(1)=1$. An additive function on $\mathbb Q$ that
fixes $1$ is the identity. $\blacksquare$
