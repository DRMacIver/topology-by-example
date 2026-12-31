---
name: Moving a panel through an arc without changing the fixed points
kind: general
concerns: {properties: [compact, locally-n-euclidean, homeomorphism-fixed-point-property, baire]}
status: lean
lean: TopologyByExample.FixedPointIndex.PanelContact.Clear.realize
---
## Statement

Let $f$ be a homeomorphism of a [compact](../properties/compact.md)
metric space $X$, and $O$ an open subset containing no fixed point
of $f$. Call an open embedding $\mathbb R^3\to X$ a *chart*.
Suppose $C$ is a finite union of compact subsets of coordinate
lines, possibly in different charts.

In a possibly different chart $e$, write $(s,w,z)$ for $e(s,w,z)$.
For $a\le b$ let $l\le r$ be continuous functions on $[a,b]$ with
equal values at each endpoint. Suppose
$$
 D_s=\{(s,0,z):l(s)\le z\le r(s)\},\qquad
 S=\bigcup_{s\in[a,b]}D_s\subseteq O.
$$
Both edges $\beta(s)=(s,0,l(s))$ and $\gamma(s)=(s,0,r(s))$ must
miss $C$. Suppose
$$
 f(C)=\beta([a,b])\cup B,
$$
where $B$ is compact and misses each nondegenerate $D_s$.

There are isotopies $P_t,Q_t$ from the identity, each supported
in a compact subset of $O$, such that $P_1$ fixes $C$ pointwise,
$Q_1$ fixes $B$ pointwise and
$$
 Q_1(\beta(s))=\gamma(s)\quad(a\le s\le b),\qquad
 \operatorname{Fix}(Q_1 f P_1)=\operatorname{Fix}(f).
$$
An isotopy here is a family of homeomorphisms with both the maps
and their inverses jointly continuous in time and position.

## Proof

*Making the contact parameters sparse.* We may change the chart
while keeping both parametrised edges fixed. We first arrange that
both compact sets
$$
 K=\{s:D_s\cap C\ne\varnothing\},\qquad
 T=\{s:f^{-1}(\beta(s))\in S\}
$$
have empty interior. Compactness follows by projecting the closed
set of contacts in the coordinate strip for $K$, and by taking a
closed preimage in $[a,b]$ for $T$.

Work with isotopies $J_t$ fixing the complement of
$$
 U=O\setminus\bigl(B\cup\beta([a,b])\cup\gamma([a,b])\bigr).
$$
This is a closed subspace of the
[complete space of isotopies](manifold-generic-coincidences.md)
with uniform convergence of maps and inverses. For each rational
$s\in[a,b]$ impose
$$
 J_1(D_s)\cap C=\varnothing,\qquad f^{-1}(\beta(s))\notin J_1(S).
$$
Each condition is open by compactness. Each is dense as well.
Indeed the contacts to be removed lie in $U$, since the original
strip meets $C$ only there, $f^{-1}(\beta(s))\in C$, and $J_1$
fixes the complement of $U$. An arbitrarily small further isotopy
in $U$ suffices for the first condition by
[separation of chart lines](three-dimensional-chart-lines.md).
Separate from the pieces of $C$ in turn, taking each new motion
small enough to preserve the previous separations by compactness.
For the second, a point on the strip can be moved off it by an
arbitrarily small local translation transverse to the plane in
the chart $J_1 e$. Use the inverse motion on the strip. Such
translations may be cut off in a small ball by a Lipschitz bump,
taking the perturbation of the identity to have Lipschitz constant
less than one. Small postcompositions approximate the original
isotopy also on inverses by uniform continuity.

By the Baire theorem take $J_t$ satisfying all the conditions.
Replace $e$ by $J_1 e$. The edges are unchanged, and the strip
still lies in $O$ with all nondegenerate segments missing $B$.
Neither $K$ nor $T$ now contains a rational.

*Separating the parameters.* There is an increasing homeomorphism
$h$ of the real line arbitrarily close to the identity with
$h(K)\cap T=\varnothing$. Indeed, by the
[compression of parameters](three-dimensional-parallel-lines.md)
a continuous nondecreasing map arbitrarily close to the identity
takes $K$ to a finite set. A small translation moves this finite
set off the nowhere dense set $T$. Interpolate the translated map
with a sufficiently small positive proportion of the identity.
The result is strictly increasing and onto, and still takes $K$
off $T$.

For $p=(s,w,z)$ in coordinate space let $d(p)$ be half the
distance to the complement of
$$
 \{(s,w,z):a<s<b,\ l(s)<z<r(s)\}.
$$
Keep $w,z$ fixed and replace $s$ by
$$
 \max\{s-d(p),\min\{s+d(p),h(s)\}\}.
$$
The resulting map $F$ is a homeomorphism. The formula is strictly
increasing and onto along each line since $d$ is $1/2$-Lipschitz
and the displacement is bounded. The continuous bijection is
proper by the same bound. It fixes both edges, preserves the
strip, and preserves the union of the nondegenerate segments.
The compact set of contacts in the coordinate strip lies where
$d>0$, so we can take $h$ close enough to give exactly $h(s)$
at every contact. Replace $e$ by $e F^{-1}$. Then $K$ is replaced
by $h(K)$, while $T$ is unchanged. Thus $K$ is still nowhere
dense and now misses $T$.

*Freeing the contact segments.* Put $A=\bigcup_{s\in K}D_s$,
a compact set. Then $f(A)\cap A$ misses $f(C)$. Otherwise there
is an $x\in A\cap C$ with $f(x)\in A$. All segments making up $A$
are nondegenerate so $f(x)$ must equal $\beta(s)$ for some
$s\in K$. This gives $s\in T$.

Take a neighbourhood of $f(A)\cap A$ with compact closure inside
$O\setminus f(C)$. By
[separation of parallel families](three-dimensional-parallel-lines.md)
there is an arbitrarily small isotopy supported in that
neighbourhood whose endpoint $J$ moves $f(A)$ off $A$.
Take its displacement smaller than the minimum of
$d_X(y,f^{-1}(y))$ on the closure when nonempty. Then $g=Jf$
has the same fixed points as $f$ and agrees with $f$ on $C$.
By compactness there is an open neighbourhood $V\subseteq O$ of
$A$ with $g(V)\cap V=\varnothing$.

*Moving the edges.* The parameters with $D_s\subseteq V$ form a
relative open neighbourhood of $K$, by compactness and continuity
of the heights. Take a continuous $0\le\theta\le1$ equal to one
on $K$ and vanishing off that neighbourhood. Put
$m=l+\theta(r-l)$. The strip from $l$ to $m$ has all its
nondegenerate segments in $V\setminus B$. The strip from $m$
to $r$ misses $C$, since at each parameter in $K$ it consists
only of the upper endpoint.

Use the [vertical motions](manifold-single-crossing.md) to carry
$l$ to $m$ by a homeomorphism $H$ supported in $V\setminus B$,
then $m$ to $r$ by $L$ supported in $O\setminus(B\cup C)$.
Both come from isotopies with compact support in $O$.
Postcomposition by $H$ preserves the fixed set of $g$, since
a new fixed point would require both $x$ and $g(x)$ in $V$.
Conjugation of $Hg$ by $L$ also preserves the fixed set, which
is outside $O$. Thus take $P_1=L^{-1}$ and $Q_1=LHJ$.
$\blacksquare$
