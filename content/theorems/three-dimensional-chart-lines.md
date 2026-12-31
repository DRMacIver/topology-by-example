---
name: Moving one family of chart lines off another in dimension three
kind: general
concerns: {properties: [compact, totally-disconnected, locally-n-euclidean]}
status: lean
lean: TopologyByExample.FixedPointIndex.ArcAvoidance.lines
---
## Statement

Let $X$ be a metric space and $e,f\colon\mathbb R^3\to X$ open
embeddings. Let $K,L$ be [compact](../properties/compact.md)
subsets of $\mathbb R^3$, each contained in a finite union of
affine lines.

For every open set $O$ containing $e(K)\cap f(L)$ and every
$\varepsilon>0$ there is an isotopy $H_t$ of $X$ from the
identity such that
$$
H_1(e(K))\cap f(L)=\varnothing,\qquad
H_t(x)=x\quad(x\notin O),\qquad
d(H_t(x),x)<\varepsilon\quad(0\le t\le1,\ x\in X).
$$
Each $H_t$ is a homeomorphism, with $H_t(x)$ and $H_t^{-1}(x)$
continuous in $(t,x)$.

## Proof

*One pair of lines.* Take coordinates $(t,z)\in\mathbb R\times\mathbb C$
in the first chart making its line the axis $z=0$. Write $A$
for the compact set of parameters on that axis, so the moving
set is $\{e(t,0):t\in A\}$. The second set $B$ can be any compact
subset of the image of an embedding $b\colon\mathbb R\to X$.

Replace $t$ by $t+u\operatorname{Re}z+v\operatorname{Im}z$.
Choose $u,v$ so that all the points $b(q)$ in the chart with
$q\in\mathbb Q$ have distinct first coordinates. For pairs with
equal imaginary parts, at most one value of $u$ per pair must
be excluded. For all remaining pairs, now exclude one value of
$v$ per pair. This shear leaves the axis unchanged.

In the new chart, still called $e$, each closed set
$$
B_t=\{z:e(t,z)\in B\}
$$
is totally disconnected. Otherwise a connected subset with two
distinct points, mapped back along $b$ after applying the chart,
would contain a nondegenerate real interval and hence two
different rationals.

Choose a compact neighbourhood $C$ in $\mathbb R$ of the
parameters of contact in $A$, so small that $e(C\times\{0\})$
lies in $O$. In the absence of contacts take the identity.
Choose a larger compact neighbourhood $W$ of $C$ and $r>0$
with $e(W\times\overline D_r)\subseteq O$, where $D_r$
is the open disk of radius $r$ at zero. Compactness gives
positive distance from the image of $A\setminus\operatorname{int}C$
to $B$ when that parameter set and $B$ are nonempty.

For arbitrarily small $\delta>0$ the open relation
$|z|<\delta$, $e(t,z)\notin B$ has nonempty path-connected
sections. Indeed no $B_t$ can contain a disk, and
[paths in the disk can avoid it](disk-avoiding-totally-disconnected.md).
Choose a [continuous section](selection-over-interval.md)
on a compact interval containing $W$. Multiply by a continuous
cutoff in $[0,1]$ equal to one on $C$ and zero outside
$\operatorname{int}W$. The result is a continuous $h$ on the
line with $|h(t)|<\delta$, zero off $W$, and $e(t,h(t))\notin B$
for $t\in C$.

For $0\le s\le1$ use the coordinate motion
$$
(t,z)\longmapsto
\left(t,z+s\max(0,1-|z|/r)\,h(t)\right).
$$
With $\delta<r/2$, the correction on each plane has Lipschitz
constant at most $1/2$. Hence each plane map is bijective by
the contraction mapping theorem. The motion and its inverse
are jointly continuous, since the continuous bijection that
also records time is the identity off a compact set. Extend it
by the identity outside the chart. By uniform continuity on
the compact tube we can take $\delta$ small enough for the
required displacement bound and to preserve separation from
$B$ off $\operatorname{int}C$. On $C$ the axis has been moved
as prescribed.

*Finite families.* Intersect each compactum with each of its
supporting lines. Separate the resulting pairs of compact
sets one at a time, transporting the first chart by each motion.
Outside $O$ no contacts can appear. At every step preserve all
earlier separations by taking the displacement smaller than
the corresponding positive distances. Also choose the bounds to
sum to less than $\varepsilon$. Composing the isotopies gives
the result. $\blacksquare$
