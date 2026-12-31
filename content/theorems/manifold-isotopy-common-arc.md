---
name: A segment containing all fixed points and mapped into its chart
kind: general
concerns: {properties: [compact, connected, locally-n-euclidean, homeomorphism-fixed-point-property]}
status: lean
lean: TopologyByExample.FixedPointIndex.isotopy_common_arc
---
## Statement

Let $X$ be a nonempty [compact](../properties/compact.md)
[connected](../properties/connected.md) metric space in which every
point is the image of zero under an open embedding $\mathbb R^m\to X$,
for some fixed $m\ge 4$. Call such embeddings charts and use the
maximum norm on $\mathbb R^m$. Fix a nonzero $v\in\mathbb R^m$ with
$\|v\|<1$ and with some coordinate zero.

There are an isotopy $H_t$ from the identity and a chart $e$ such
that, for $I=[0,1]$ and $S=\{e(sv):s\in I\}$,
$$
\{x:H_1(x)=x\}\subseteq S,\qquad H_1(S)\subseteq e(\mathbb R^m).
$$
Each $H_t$ is a homeomorphism of $X$ and both $H_t(x)$ and $H_t^{-1}(x)$
are continuous in $(t,x)$.

## Proof

*Keeping fixed points stationary.* Choose $r>0$ such that every ball
of radius $2r$ in $X$ lies in the image of an open unit cube under
some chart. Such an $r$ exists by the Lebesgue number lemma.
By the [coincidence theorem](manifold-generic-coincidences.md) choose
an isotopy $G_t$ from the identity moving every point by less than
$r$ throughout, whose endpoint $g$ has a fixed set $F$ admitting
finite disjoint covers by open chart boxes of arbitrarily small
diameter.

Take one such cover with diameters less than $r$. The part of $F$
in each box is closed in $X$, since the other boxes cover its
complement in $F$. The tracks of points of the box stay in one
open unit cube in chart coordinates, by the choice of $r$. In these
coordinates interpolate between each track and the straight segment
joining its endpoints, using a continuous weight equal to one on
the part of $F$ in the box and zero outside the box. The interpolation
extends continuously by the original tracks, since the coordinates
are bounded and the chart is uniformly continuous on the closed
cube. Doing this in each box gives a homotopy $L_t$ from the identity
to $g$ with $L_t(x)=x$ for every $x\in F$.

A nondegenerate segment in a chart is a nonempty perfect set.
By the [placement theorem](manifold-placement-perfect-set.md)
there is a homeomorphism carrying $F$ into such a segment with
coordinate endpoints zero and $v$. Composing that chart with
the inverse homeomorphism gives a chart $e$ with $F\subseteq S$.
Put $\gamma(s)=e(sv)$ and $U=e(\mathbb R^m)$.

*Removing intersections.* Let $C$ consist of those $s$ for which
$L_t(\gamma(s))$ leaves $U$ at some time. This set is closed by
compactness of $I$, and $\gamma(C)$ misses $F$. We shall find
an isotopy $P_t$ starting at the identity, preserving $U$ throughout,
such that
$$
P_1g\gamma(C)\cap S=\varnothing,\qquad
\{x:P_1g(x)=x\}=F.
$$

Let $B$ be the closed unit cube in $\mathbb R^m$ and put
$K=C\cap(g\gamma)^{-1}(e(B))$. The compact set $g\gamma(K)$
lies in $U\setminus F$, since $g$ is injective and fixes $F$.
Take an open neighbourhood $D$ of this compactum whose closure
lies in $U\setminus F$. Require $P_t$ to fix the complement of $D$
pointwise and to move each point by less than a positive lower bound
for $d(g(x),x)$ on $\overline D$. This ensures the equality of fixed
sets. Indeed, $P_1g(x)=x$ is then impossible inside $D$, and off
$D$ it implies $g(x)=x$ by injectivity. Also require the motion small
enough that no point outside $e(B)$ can be carried into $S$.

On $K$ approximate $e^{-1}g\gamma$ by a continuous map into finitely
many lines, for example by extending to $I$ and interpolating on
a fine subdivision. An arbitrarily small translation makes the
approximating map miss $\mathbb R v$, since forbidden translations
lie in finitely many affine spaces of dimension at most two.
Applying $e$ gives a map $f\colon K\to X$ arbitrarily close to
$g\gamma|_K$, with image disjoint from $S$.

Now $g\gamma|_K$ lies on a segment in the chart $g\circ e$. By
[ambient approximation for nearby targets](manifold-homotopy-on-lines.md),
if $f$ was chosen sufficiently close, we may approximate it
arbitrarily well by $P_1g\gamma|_K$ with $P_t$ satisfying the
requirements above. The compact image of $f$ misses $S$, so we can
ensure $P_1g\gamma(K)$ misses $S$ as well. The bound on motion
takes care of $C\setminus K$.

*Putting the image in the chart.* Write $b=P_1g\gamma$. This arc
lies on a segment in the chart $P_1ge$. The homotopy
$$
R_t(s)=P_{1-t}L_{1-t}(\gamma(s))
$$
starts at $b$ and ends at $\gamma$. Whenever $b(s)\in S$ we have
$s\notin C$, so the entire track lies in $U$. Hence an
[isotopy fixing the segment](manifold-engulf-arc.md) has an endpoint
$\psi$ carrying $b(I)$ into $U$. Set
$$
H_t=\psi P_tG_t\psi^{-1}.
$$
The endpoint fixes exactly $\psi(F)=F$ and maps $S$ into $U$,
as required. $\blacksquare$
