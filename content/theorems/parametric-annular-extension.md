---
name: Filling separated holes in a continuous family of embeddings
kind: general
concerns:
  properties: [metrizable, locally-compact]
status: lean
lean: TopologyByExample.FixedPointIndex.fill_holes_family
---
## Statement

Let $E$ be a real normed space with [compact](../properties/compact.md)
closed balls and let $T$ be compact Hausdorff. Let $0<a<b$ and suppose
the distinct points of $C\subseteq E$ are at least $2b$ apart. Write
$$
U=\{x:\|x-c\|>a\text{ for every }c\in C\}.
$$
For every $\varepsilon>0$ there is a $\delta>0$ with the following
property.

Suppose $h_t:U\to E$ are open embeddings with
$\|h_t(x)-x\|<\delta$, jointly continuous in $(t,x)\in T\times U$.
Then there are homeomorphisms $H_t$ of $E$, jointly continuous in
$(t,x)\in T\times E$, satisfying
$$
H_t(c)=c\quad(c\in C),\qquad \|H_t(x)-x\|<\varepsilon
$$
and agreeing with $h_t$ outside the open balls of radius $b$ about $C$.

## Proof

First consider one [annulus](annular-extension.md)
$1<\|x\|<10$ with displacement less than $1/40$.
We check joint continuity of the construction there. Its first step
conjugates a radial homeomorphism $P$ by $h_t$ and extends by the
identity. The support of $P$ lies in $2\le\|x\|\le9.8$.

Put $A=\{x:1.5\le\|x\|\le9.95\}$. For any $y$ with
$1.9<\|y\|<9.9$, the ball $B(y,1/40)$ meets $h_t(A)$ at $h_t(y)$
and misses the images of both boundary spheres of $A$. Thus
$h_t(A)$ meets this connected ball in a nonempty relatively open and
closed set, so contains $y$.

The map $(t,x)\mapsto(t,h_t(x))$ on $T\times A$ is a homeomorphism
onto its image by compactness and injectivity. Its inverse supplies
joint continuity of the conjugate on $1.9<\|y\|<9.9$. The image of
$T\times\{2\le\|x\|\le9.8\}$ is closed and lies in this open band.
Off that image the conjugate is locally the identity. Composing with
the fixed central contraction therefore gives a jointly continuous
family $k_t$.

At $x\ne0$ the filling has the local formula
$k_t^n h_t((3/2)^n x)$ for an integer $n\ge0$ independent of $t$.
The same formula works across the edge of a shell by the collar
identity. Near zero the norm is bounded by $9.1(9/10)^n$ with
$n\to\infty$ as $x\to0$, uniformly in $t$. This proves joint
continuity there too.

Now use the [simultaneous filling construction](simultaneous-annular-extension.md).
The initial change of scale is independent of $t$. Choose $\delta$
small enough that the conjugated maps move points by less than $r/40$
for the chosen small radius $r$. In each open ball of radius $10r$
the preceding proof applies in rescaled coordinates. A point outside
all these balls has a neighbourhood meeting none of the balls of
radius $6r$, so there the exterior formula works for every parameter.
This gives joint continuity everywhere. The pointwise conclusions
follow from the simultaneous filling theorem's construction.
$\blacksquare$
