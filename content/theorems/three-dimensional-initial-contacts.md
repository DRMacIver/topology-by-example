---
name: Moving an image arc that initially meets its source
kind: general
concerns: {properties: [compact, locally-n-euclidean, homeomorphism-fixed-point-property]}
status: lean
lean: TopologyByExample.FixedPointIndex.Cancellation.Three.Preparation.move_arc
---
## Statement

Let $f$ be a homeomorphism of a [compact](../properties/compact.md)
metric space $X$ with no fixed point in an open set $U$. Call an
open embedding $\mathbb R^3\to X$ a *chart*. Suppose $C$ is a
compact subset of a coordinate line in a chart and
$$
 f(C)=\beta([0,1])\cup B,\qquad B\cap U=\varnothing,
$$
where $B$ is compact and $\beta(s)=e(s,0,0)$ in a possibly
different chart $e$.

Let $G_t$ be an isotopy from the identity fixing an open
neighbourhood of both endpoints of $\beta$ pointwise. Suppose
$G_t(\beta(s))\in U$ for $0<s<1$ and all $t\in[0,1]$, and that
the final arc $G_1\circ\beta$ misses $C$. The initial arc may
meet $C$.

There are isotopies $P_t,Q_t$ from the identity supported in
compact subsets of $U$, with $P_1$ fixing $C$ pointwise and
$Q_1$ fixing $B$ pointwise, such that
$$
 Q_1(\beta(s))=G_1(\beta(s))\quad(0\le s\le1),\qquad
 \operatorname{Fix}(Q_1 f P_1)=\operatorname{Fix}(f).
$$
For each isotopy we require joint continuity of the maps and
their inverses in time and position.

## Proof

Put $A=\beta([0,1])$ and $Z=G_1(A)$. The compact set $A\cap C$
lies in $U\setminus Z$, since the stationary endpoints belong
to $Z$ and $Z$ misses $C$. Choose a neighbourhood of $A\cap C$
with compact closure $K$ in $U\setminus Z$.

By [separation of chart lines](three-dimensional-chart-lines.md)
there is an arbitrarily small isotopy supported in $K$ whose
final map $J$ moves $A$ off $C$. If $K$ is nonempty, take the
displacement smaller than the positive minimum on $K$ of
$d(y,f^{-1}(y))$. Then $Jf$ has the same fixed set as $f$.
Indeed $J(y)=f^{-1}(y)$ is impossible for $y\in K$, and
$J(y)=y$ everywhere else.

Apply the [arc motion theorem](three-dimensional-arc-motion.md)
to $Jf$ with initial arc $J\circ\beta$ and isotopy
$JG_tJ^{-1}$. The initial arc lies on a coordinate line in the
chart $Je$. The isotopy fixes the image under $J$ of the
stationary neighbourhood, and its interior tracks stay in $U$
because $J$ preserves $U$. The final arc is still $G_1\circ\beta$
since $J$ fixes $Z$, and $B$ is unchanged as well. Compose the
postcomposition obtained there with the initial motion ending in
$J$ to get the required isotopies. $\blacksquare$
