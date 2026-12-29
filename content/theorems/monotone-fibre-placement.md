---
name: Moving a compact family into a neighbourhood of its vertical intervals
kind: general
concerns: {properties: [compact]}
status: lean
lean: TopologyByExample.FixedPointIndex.fibre_placement
---
## Statement

Let $P$ be a [compact](../properties/compact.md) space and $Z$ a
metric space in which closed balls are compact. Use the maximum
metric on $\mathbb R\times Z$. Suppose $z\colon P\to Z$ and
$u,v\colon P\to\mathbb R$ are continuous, with
$|v(x)-u(x)|\le a$ everywhere for some $a>0$.
Write $p(x)=(u(x),z(x))$.

Let $U\subseteq\mathbb R\times Z$ be open. Assume that
$$
z(x)=z(y),\quad v(x)\le w\le v(y)
\quad\Longrightarrow\quad (w,z(x))\in U.
$$
There is an isotopy $H_t$ of $\mathbb R\times Z$ starting at the
identity, preserving the $Z$ coordinate and satisfying
$$
H_1(p(x))\in U\quad(x\in P).
$$
Throughout the isotopy the displacement is at most $a$, and a point
$q$ stays fixed if $d(q,p(x))\ge a$ for all $x\in P$. Both $H_t(q)$
and $H_t^{-1}(q)$ are continuous in $(t,q)$.

## Proof

For empty $P$ take the identity. Otherwise, in
$P\times P\times[-a,a]$ consider the triples $(x,y,h)$ for which
$(w,z(x))\notin U$, where $w=u(x)+h$. This set is closed, hence
compact. On it the continuous function
$$
\max\{d(z(x),z(y)),v(x)-w,w-v(y)\}
$$
is strictly positive, so choose a positive lower bound $\delta$.

Choose $M$ bounding $|v|$ and $N>0$ with $N\delta>2M$. Put
$$
c(s)=\max_{y\in P}\bigl(v(y)-N d(s,z(y))\bigr).
$$
Compactness gives the maximum, and the common Lipschitz bound $N$
gives continuity. At $s=z(x)$ we have $v(x)\le c(s)$ and every
maximiser $y$ satisfies $d(s,z(y))<\delta$, since otherwise it
would contribute less than $-M$.

For $q=(r,s)$ set $\alpha(q)=\max\{0,a-d(q,p(P))\}$ and clamp
$c(s)$ to the interval $[r-\alpha(q),r+\alpha(q)]$, obtaining
$$
T(q)=\max\{r-\alpha(q),\min\{r+\alpha(q),c(s)\}\}.
$$
Both ends of the interval are nondecreasing in $r$, since $\alpha$
is 1-Lipschitz. Hence $T$ is nondecreasing on each fibre. At $p(x)$
the interval contains $v(x)$, and for a maximiser $y$ as above
$$
v(x)\le T(p(x))\le c(z(x))\le v(y).
$$

Take $0<\lambda<1$ with $(1-\lambda)a<\delta$ and put
$$
H_t(r,s)=\bigl((1-t\lambda)r+t\lambda T(r,s),s\bigr).
$$
The displacement and support bounds follow from the clamp.
The first coordinate is continuous and strictly increasing in $r$,
and bounded displacement makes it onto. Retaining $t$ as an extra
coordinate gives a continuous bijection of a metric space with
compact closed balls. Its displacement is bounded, so preimages of
compact sets are closed and bounded, hence compact. This gives
joint continuity of the inverses.

Finally, the first coordinate $w$ of $H_1(p(x))$ differs from
$T(p(x))$ by less than $\delta$. For the chosen $y$ all three
terms in the initial maximum are less than $\delta$ and
$|w-u(x)|\le a$. Thus $H_1(p(x))\in U$. $\blacksquare$
