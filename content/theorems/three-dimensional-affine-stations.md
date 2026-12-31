---
name: Affine chart returns at finitely many prescribed stations
kind: general
concerns: {properties: [compact, locally-n-euclidean, metrizable]}
status: lean
lean: TopologyByExample.FixedPointIndex.Cancellation.Three.affine_stations
---
## Statement

Let $X$ be a [compact](../properties/compact.md) metric space,
$f$ a homeomorphism of $X$ and $e:\mathbb R^3\to X$ an open
embedding. Use coordinates $(s,w,z)$ and the maximum norm.
Let $D$ be a compact subset of the plane $w=0$ and $U$ an
open subset of $\mathbb R^3$. Assume that for every return
$$
 x,y\in D,\qquad f(e(x))=e(y),
$$
both $x$ and $y$ belong to $U$ and there is a compactly
supported homeomorphism $H$ of $\mathbb R^3$ with $fe=eH$
on a neighbourhood of $x$.

Given a finite set $A\subseteq\mathbb R$ and $\varepsilon>0$,
there is a homeomorphism $L$ of $\mathbb R^3$ supported in a
compact subset of $U$ with $\|L(v)-v\|<\varepsilon$ for every
$v$, having the following property. Whenever
$$
 x,y\in D,\qquad f(e(x))=e(L(y)),\qquad
 s(x)\in A\ \text{or}\ s(y)\in A,
$$
there is an affine map $F:\mathbb R^3\to\mathbb R^3$ with
$f(e(v))=e(L(F(v)))$ throughout a neighbourhood of $x$.

For example, the local models $H$ exist on a compact metric
three-manifold when $f$ is the last map of an isotopy from
the identity and the track of each $e(x)$ in the hypothesis is
[homotopic relative to its endpoints to a path in the chart](three-dimensional-chart-return.md).

## Proof

Write $a=fe$, $b=e$ and $K=\{x\in D:s(x)\in A\}$. The set of
points $x$ at which $a=bH$ locally for some compactly supported
$H$ is open. Thus the compact intersection $a(D)\cap b(D)$
has an open neighbourhood $O$ whose closure is contained in
$b(U)$ and in the image under $a$ of this open set.

These models persist when we postcompose either chart with a
homeomorphism supported in a compact part of $O$. Indeed, the
motion restricts to a compactly supported homeomorphism in
either chart, and the models for the reverse transition are
the inverses of the given ones. All contacts remain in $O$
because the charts are unchanged outside $O$.

By [separating the two families of chart lines](three-dimensional-parallel-lines.md),
move $a$ so that $a(K)$ misses $b(K)$. Use an open set with
closure in $O$ containing their original intersection, to obtain
compact support in $O$. Next apply the
[one-sided affine adjustment](chart-lines-affine-contacts.md)
to the current $a$ and $b$, using $O\setminus b(K)$.
This moves $a$ again and makes $b^{-1}a$ affine near every
$x\in K$ with $a(x)\in b(D)$. The two images of $K$ remain
disjoint since this motion fixes $b(K)$ pointwise.

Now interchange the charts and apply the same adjustment to $b$
using $O\setminus a(K)$. The first family of affine germs is
unchanged because this last motion fixes a neighbourhood of
$a(K)$. It gives affine germs in the reverse direction at
contacts coming from $K$ in the second chart. The linear part
of a locally injective affine map is invertible, so these germs
are affine in the forward direction too.

Postcompose both charts with the inverse of the last motion.
This preserves the transition and restores the second chart.
The resulting pair is $Gfe,e$ for a homeomorphism $G$ supported
in a compact subset of $O$. Each of the three motions can be
arbitrarily small. The inverse of a motion has the same uniform
displacement bound, so $G$ and $G^{-1}$ can be arbitrarily small
as well. Restrict $G^{-1}$ to the coordinates of $e$, obtaining
$L=e^{-1}G^{-1}e$ supported in a compact part of $U$. Uniform
continuity of $e^{-1}$ on $\overline O$ gives the prescribed
bound on $L$. The affine germs just obtained are precisely those
of $e^{-1}Gfe=(eL)^{-1}fe$ at the stated contacts.
$\blacksquare$
