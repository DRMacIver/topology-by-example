---
name: Moving a straight set off a topological image of a nowhere dense plane set
kind: general
concerns: {properties: [compact, locally-n-euclidean]}
status: lean
lean: TopologyByExample.FixedPointIndex.Cubical.avoid_residual
---
## Statement

Give $\mathbb R^3$ the maximum norm. Let $D$ be a
[compact](../properties/compact.md) subset of
$\mathbb R^2\times\{0\}$ with empty interior in that plane,
and $J$ a homeomorphism of $\mathbb R^3$. Let $K$ be a compact
subset of the first coordinate axis and $O$ an open neighbourhood
of $K$.

For every $\varepsilon>0$ there is a homeomorphism $g$ of
$\mathbb R^3$, supported in a compact subset of $O$ and given by
[finitely many affine formulas](finite-affine-shear.md), such that
$$
\|g(x)-x\|_\infty<\varepsilon\quad\text{for all }x,
\qquad g(K)\cap J(D)=\varnothing.
$$

## Proof

If $K$ is empty, take the identity. Otherwise put $B=J(D)$ and
choose $\beta>0$ so that $12\beta<\varepsilon$ and the open
$6\beta$-neighbourhood of $K$ lies in $O$. Write
$\alpha(t)=(t,0,0)$ and $(t,p)=(t,p_1,p_2)$.

*Choosing parallel segments.* At each $t$ choose
$p\in[0,\beta]^2$ such that
$$
\alpha(t)\in K\quad\Longrightarrow\quad(t,p)\notin B.
$$
Indeed, if $\{t\}\times(0,\beta)^2$ lay in $B$, then applying
$J^{-1}$ and dropping the last coordinate would give a continuous
injection of an open square into $\mathbb R^2$ with image in
the projection of $D$. Invariance of domain makes this image
open, contradicting the empty interior of $D$ in its plane.

By closedness of $K$ and $B$ the same choice works on an open
interval about $t$. Take a closed interval with all first
coordinates of $K$ in its interior. By the Lebesgue number lemma
subdivide it into finitely many closed intervals on each of
which one constant choice works.

*Joining two successive segments.* On a subinterval $[u,v]$
with choice $p$, let $q$ be the choice on the next one. If
$p\ne q$, interpolate linearly from $p$ to $q$ on a short interval
$[l,r]\subset(u,v)$ with $v-l<\beta$, keeping $p$ before $l$ and
$q$ after $r$. Take $l$ close enough to $v$ that $q$ works on
$[l,v]$ too. If $\alpha(v)\notin K$, we may also arrange that
$\alpha([l,v])$ misses $K$. Then this interpolation needs no
correction.

Suppose $\alpha(v)\in K$. Both $(v,p)$ and $(v,q)$ miss $B$,
so take $l$ close enough to $v$ that both parallel segments miss
$B$ throughout $[l,v]$. The sloping connector between $(l,p)$
and $(r,q)$ may meet $B$. Write $R$ for rotation through a right
angle in the transverse plane. The affine isomorphism
$$
A(x,y,z)=\bigl(l+(r-l)x,\ p+y(q-p)+zR(q-p)\bigr)
$$
carries the diagonal $(t,t,0)$, $0\le t\le1$, to this connector.
The image of $[0,1]^2\times[-1,1]$ lies in
$$
W=\{(s,w):u<s<v\}\cap B(\alpha(v),4\beta)\subseteq O
$$
since each transverse coordinate has absolute value at most
$3\beta$. Use the [diagonal detour](sparse-plane-detour.md) for
$A^{-1}J$ in $A^{-1}(W)$ and conjugate back by $A$. This gives
a homeomorphism supported in a compact subset of $W$ that sends
the connector off $B$ and fixes the two attached parallel rays.

*Realising the graph.* The interpolations define a continuous
piecewise linear function $\gamma$ with finitely many pieces
and values in $[0,\beta]^2$, extended constantly at the two
outer ends. The corrections lie in disjoint open slabs and each
preserves its own support. Thus their composite $h$ moves each
point by less than $10\beta$ and satisfies
$$
h(t,\gamma(t))\notin B\qquad\text{whenever }\alpha(t)\in K.
$$

Use two [confined shears](finite-affine-shear.md) in succession,
with speeds $\gamma_1(t)$ and $\gamma_2(t)$ in the two transverse
coordinate directions. Prescribe the first on $K$ and the second
on the image of $K$ under the first. All prescribed tracks lie
in $O$ and each shear moves every point by at most $\beta$.
Their composite takes $\alpha(t)\in K$ to $(t,\gamma(t))$.
Following this composite by $h$ gives $g$. All maps used are
given by finitely many affine formulas with support in a compact
subset of $O$, and the total displacement is less than
$12\beta$. $\blacksquare$
