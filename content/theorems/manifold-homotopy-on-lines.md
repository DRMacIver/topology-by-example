---
name: Moving a compact set on chart lines along a homotopy
kind: general
concerns: {properties: [compact, locally-n-euclidean]}
status: lean
lean: TopologyByExample.FixedPointIndex.OnChartLines.approximate_homotopy
---
## Statement

Let $X$ be a [compact](../properties/compact.md) metric space in which
every point is the image of zero under an open embedding
$\mathbb R^m\to X$, for some fixed $m\ge 4$. Call such open embeddings
charts and use the maximum norm in their domains. Suppose $P$ is a
compact metric space and $b\colon P\to X$ is an embedding of the
form $b=C\circ a$, where $C$ is a chart and $a(P)$ lies on finitely
many affine lines inside the open unit cube.

Let $J_t\colon P\to X$ be a homotopy with $J_0=b$. Suppose all its
nonconstant tracks lie in a common compact subset $K$ of an open
set $O\subseteq X$. For every $\varepsilon>0$ there is an ambient
isotopy $H_t$ starting at the identity and fixing $X\setminus O$
pointwise, such that
$$
d(H_1(b(x)),J_1(x))<\varepsilon\qquad(x\in P).
$$
Here $H_t$ is a homeomorphism of $X$ for each $t\in[0,1]$, and
$H_t(y)$ and $H_t^{-1}(y)$ are continuous in $(t,y)$.
The maps $J_t$ may fail to be injective.

## Proof

Call a map $g\colon P\to X$ approximable if it is a uniform limit
of maps $H_1\circ b$ for isotopies as above.

*Nearby targets.* First fix an open neighbourhood $W$ of $b(P)$
and a bound $\sigma>0$ on ambient motion. Every continuous $g$
sufficiently close to $b$ can be approximated arbitrarily well by
$H_1\circ b$ with $H_t$ fixing $X\setminus W$ and moving every point
less than $\sigma$.

Indeed, choose $A>0$ so small that the closed $8A$-neighbourhood of
$a(P)$ lies in the unit cube and in $C^{-1}(W)$. Make it small enough
also that changing coordinates by at most $2A$ in the closed unit
cube moves their images by less than $\sigma$. For $g$ close enough
to $b$, its image lies in the chart and $C^{-1}g$ is within $A$ of
$a$, by compactness. Apply the
[local approximation theorem](isotopy-approximation-near-lines.md)
on $a(P)$ to the map $a(x)\mapsto C^{-1}g(x)$. Transport the isotopy
by $C$ and extend it by the identity. Its support lies in a compact
subset of the chart, so the extension is continuous in both directions.

*A different chart.* Let $D$ be a chart with image in $O$. Write
$B_r$ for the closed coordinate cube of radius $r$. Given a continuous
$f\colon\mathbb R^m\to\mathbb R^m$ that changes a point only when
both that point and its image lie in $B_{1/8}$, we claim that the
action of $DfD^{-1}$, extended by the identity, on $b(P)$ can be
approximated arbitrarily well by an ambient isotopy endpoint fixing
the complement of the chart.

Restrict to $P_0=b^{-1}(D(B_2))$. We shall make a preliminary
move $R_t$ of size less than $\sigma$, so small that it cannot take
any point of $b(P\setminus P_0)$ into $D(B_1)$. Choose $\sigma$
smaller also than the desired approximation error.

On $P_0$ approximate $D^{-1}b$ by a continuous map $l$ into a finite
union of lines. This is possible by the
[cone approximation](isotopy-approximation-on-lines.md) on $a(P_0)$,
applied to $a(x)\mapsto D^{-1}b(x)$. Along each line the coordinate
formulas for the approximation are selected from finitely many
affine functions, so its image lies on finitely many lines.
Choose $l$ close enough that $Dl$ is a nearby target for the first
step with $W=D(\mathbb R^m)$ and bound $\sigma$, and that $Dfl$
approximates $DfD^{-1}b$ to within a third of the desired error.

By the [approximation in a cube](isotopy-approximation-on-lines.md)
on $l(P_0)$ in the chart $D$, choose an ambient isotopy $Q_t$
fixing the complement of $D(B_1)$, with $Q_1Dl$ within another
third of the error of $Dfl$. Now use the nearby target result to
choose $R_t$ with $R_1b$ so close to $Dl$ on $P_0$ that $Q_1R_1b$
is within the final third of the error of $Q_1Dl$. This choice is
possible by uniform continuity of $Q_1$. On $P\setminus P_0$ only
the preliminary move has an effect, so $Q_tR_t$ proves the claim.

*Changing an approximable map.* Suppose $g$ is approximable and
$h$ is continuous, with $g(x),h(x)\in D(B_{1/64})$ whenever
$g(x)\ne h(x)$. We show that $h$ is approximable. Choose an actual
embedding $q=H_1\circ b$ arbitrarily close to $g$. It still lies on
finitely many lines in the chart $H_1\circ C$. When $g(x)\ne h(x)$
we can ensure $q(x)\in D(B_{1/32})$. Whenever $q(x)\in D(B_{1/16})$
we can also ensure $h(x)\in D(B_{1/8})$, since $h=g$ except in the
smallest cube.

Prescribe $D^{-1}h(x)$ at the points $D^{-1}q(x)\in B_{1/16}$.
These are continuous data on a compact set since $q$ is an embedding.
Extend them over $\mathbb R^m$ with values in $B_{1/8}$ by the
Tietze extension theorem applied coordinatewise. Interpolate with
the identity using a continuous cutoff equal to one on $B_{1/32}$
and zero off $B_{1/16}$. The resulting map $f$ has the support
condition of the previous step. It sends $D^{-1}q(x)$ exactly to
$D^{-1}h(x)$ in the inner cube. On the collar, $h(x)=g(x)$ and
the interpolation is no farther from $D^{-1}h(x)$ than
$D^{-1}q(x)$ was. By uniform continuity in both directions on
these compact cubes the error there can be made arbitrarily small.
Elsewhere the error is bounded by the original approximation error
for $q$. Apply the preceding step on $q(P)$ and compose the
isotopies to conclude.

*Following the homotopy.* Take finitely many charts $D_i$ with
images in $O$ whose open coordinate cubes of radius $1/256$ cover
$K$. Indeed, a chart centred at any point of $K$ can first be
restricted to a ball and reparametrised over all of $\mathbb R^m$.
Choose continuous $\beta_i\colon X\to[0,1]$ equal to one on
$D_i(B_{1/256})$ and zero outside $D_i(B_{1/128})$.
For all sufficiently close times $t,s$, if $\beta_i(J_t(x))\ne 0$
then $J_u(x)\in D_i(B_{1/64})$ for all times $u$ between $t$ and $s$.
This follows from uniform continuity and the positive margins
between the nested cubes.

Suppose $J_t$ is approximable. Move the time at each parameter
$x$ from $t$ towards $s$ by using
$$
J_{(1-\alpha(x))t+\alpha(x)s}(x),
$$
where $\alpha$ starts at zero and is successively replaced by
$\max(\alpha,\beta_i\circ J_t)$. Each replacement changes the map
only within one chart core, so preserves approximability. At the end
every nonconstant track has reached time $s$, and the other tracks
give the same point at every time. Thus $J_s$ is approximable.
Subdividing the time interval and starting at $b=J_0$ proves the
claim. $\blacksquare$
