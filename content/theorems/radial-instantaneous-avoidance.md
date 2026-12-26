---
name: Instantaneous avoidance at a centre of radial scaling
kind: general
concerns:
  properties: [contractible]
status: lean
lean: TopologyByExample.UnstablePoint.Radial.instantPush_iff
---
## Statement

Let $a$ be a point of $X$. Suppose a continuous function
$r:X\to[0,\infty)$ vanishes just at $a$ and the sets
$\{x:r(x)<\delta\}$ for $\delta>0$ form a neighbourhood basis at $a$.
Suppose also that $X$ admits a **radial scaling**, a continuous map
$S:X\times[0,1]\to X$ satisfying
$$
S(x,1)=x,\qquad r(S(x,u))=u r(x).
$$
Then $E=X\setminus\{a\}$ is [contractible](../properties/contractible.md)
if and only if some homotopy of the identity of $X$ misses $a$ at
every positive time.

## Proof

The map $(x,t)\mapsto S(x,1-t)$ contracts $X$ to $a$. If a homotopy
as in the statement exists, the inclusion $E\to X$ is a
[homotopy equivalence](instantaneous-avoidance-homotopy-equivalence.md),
so $E$ contracts too.

Conversely let $H:E\times[0,1]\to E$ contract $E$ to $y$. Set
$$
v(x,t)=
\begin{cases}
H(x,\min\{1,t/r(x)\})&x\ne a,\\
y&x=a.
\end{cases}
$$
This is continuous away from $(a,0)$. In particular it equals $y$
on the open set $r(x)<t$. Now put
$$
P(x,t)=S\left(v(x,t),\min\left\{1,\frac{r(x)+t}{r(v(x,t))}\right\}\right).
$$
Its radius is $\min\{r(v(x,t)),r(x)+t\}$. Thus $P(a,0)=a$ and $P$
is continuous there by the neighbourhood basis hypothesis. Elsewhere
the formula is continuous since $v$ is continuous and has positive
radius. For $x\ne a$ the scaling factor is one at time zero, giving
$P(x,0)=x$. For $t>0$ the radius is strictly positive everywhere.
$\blacksquare$
