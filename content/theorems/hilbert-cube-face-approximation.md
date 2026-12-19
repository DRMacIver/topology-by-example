---
name: Approximating a map on a face of the Hilbert cube
kind: general
concerns:
  properties: [compact, metrizable]
status: lean
lean: TopologyByExample.Unknot.approximate_on_face
---
## Statement

Write $Q=[0,1]^{\mathbb N}$ for the [Hilbert cube](../spaces/hilbert-cube/index.md).
Let $D\subseteq E$ be finite sets of coordinates and let $\delta,\varepsilon>0$.
Suppose $F\colon Q\to Q$ is continuous and $|F(x)_i-x_i|<\delta$ for
every $i\in D$ and every $x$. For all but finitely many $k$ there is a
homeomorphism $h$ of $Q$ satisfying the same bound and
$$
  |h(x)_i-F(x)_i|<\varepsilon
  \quad\text{whenever }x_k=0,\quad i\in E.
$$

## Proof

First consider a square with coordinates $(r,t)$. We want to change $t$ on
the edge $r=0$ by a prescribed amount without moving any point too far in
the $t$ direction. Hold $b=\min(r,t)$ fixed and use $d=t-r$ to parametrize
the resulting bent interval. Its endpoints are $-(1-b)$ and $1-b$, and
$t=b+\max(d,0)$.

For $0<\alpha<1$ and $u\geq 0$ replace $d$ by
$$
  d+(1-\alpha)\min\{u,1-b-|d|\}.
$$
The added term has Lipschitz constant at most $1-\alpha$ as a function of
$d$, so the new parameter increases strictly, fixing the endpoints.
This gives a continuous bijection of the square, hence a homeomorphism.
It moves $t$ by at most $u$. On $r=0$ it keeps $r=0$ and brings $t$ to a distance of at most
$\alpha$ of $\min(1,t+u)$. For $u<0$ reflect $t$, apply the construction
with $-u$, and reflect back. The two formulas agree at $u=0$.

The displacement $u$ can therefore depend continuously on any coordinates
left fixed. Indeed, the resulting map is continuous and bijective on the
whole cube, by bijectivity on each square. Use $r=x_k$ throughout.
On $r=0$ we can first move a coordinate down by a prescribed displacement
of $-1$ and then up by $y\in[0,1]$ to obtain a value within $2\alpha$ of $y$.
Alternatively, if we estimate its initial value $t$ by $z$, the single
displacement $y-z$ gives error at most $|t-z|+\alpha$, since projection
to $[0,1]$ does not increase distances.

By compactness, choose a finite $B\supseteq E$ and $\alpha>0$ small enough
that points within $2\alpha$ on $B$ have images under $F$ within
$\varepsilon/2$ on $E$, with $3\alpha<\varepsilon/2$ and $\alpha<1$.
Take $k\notin B$. For each $j\in B$ use a different coordinate outside
$B\cup\{k\}$ to record $x_j$ within $2\alpha$ on the face, by the two
motions just described. Let $z$ have these recorded values on $B$ and
zeros elsewhere.

Keeping the recording coordinates fixed, use two motions for each
$i\in E\setminus D$ with target $F(z)_i$. For each $i\in D$ use the
single displacement $F(z)_i-z_i$. This last step moves coordinate $i$
by less than $\delta$ on the whole cube. On the face, every coordinate
in $E$ now differs from $F(z)_i$ by at most $3\alpha$, as required.
$\blacksquare$
