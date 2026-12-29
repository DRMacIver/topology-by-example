---
name: Finite regular returns to vertical segments in a chart
kind: general
concerns: {properties: [compact, locally-n-euclidean, metrizable]}
status: lean
lean: TopologyByExample.FixedPointIndex.StationContacts.position
---
## Statement

Let $X$ be a [compact](../properties/compact.md) metric space,
$f$ a homeomorphism of $X$ and $e:\mathbb R^3\to X$ an open
embedding. Use coordinates $(s,w,z)$ with the maximum norm.
Let $D$ be a compact subset of the plane $w=0$ and $U$ an
open set in $\mathbb R^3$ meeting this plane only in $D$.
Assume that every pair $x,y\in D$ with $f(e(x))=e(y)$ satisfies
$x,y\in U$ and that near each such $x$ one has $fe=eH$ for
some compactly supported homeomorphism $H$ of $\mathbb R^3$.

For every $\varepsilon>0$ there are homeomorphisms $P,Q$ of
$\mathbb R^3$, supported in a compact part of $U$ and moving
each point by less than $\varepsilon$, such that the pairs
$$
 x,y\in D,\qquad s(x)=s(y),\qquad f(e(Px))=e(Qy)
$$
are finite in number and have distinct values of $s(x)$.
At each such pair the transition $(eQ)^{-1}feP$ is affine
near $x$ and its linear part $A$ makes the map
$$
 u\longmapsto\bigl(s(u)-s(Au),w(u),w(Au)\bigr)
$$
injective. Thus the three equations imposing equal first
coordinates and membership in the plane are independent.

The local models $H$ exist when $f$ is the last map of an isotopy from the identity and the
track of each such $e(x)$ is
[homotopic relative to its endpoints to a path in the chart](three-dimensional-chart-return.md).

## Proof

Write $F=fe$ and $G=e$. At each step we precompose one or
both of these embeddings with a small change of coordinates.
The displacement bounds add under composition. By compactness
all contacts $F(x)=G(y)$ for $x,y\in D$ stay in a fixed compact
part $K$ of $U$ on both sides under sufficiently small changes.
Indeed the projections of the original compact set of pairs
lie in $U$. Choose $K$ containing these projections in its
interior. On the compact set of pairs outside the interior of
$K\times K$, the function $d_X(F(x),G(y))$ has a positive
minimum if there are any such pairs.

Choose the finite set of levels supplied by the
[two shifts](staggered-stations.md) for $K$ and a small
displacement bound. Apply the
[affine adjustment at these levels](three-dimensional-affine-stations.md)
to $G$. The transition $G^{-1}F$ is now affine near every
contact where either first coordinate is at one of the chosen
levels. The contacts without an affine neighbourhood form a
compact set, so it suffices for either coordinate to be
sufficiently close to a chosen level.

Now apply the two shifts to $F$ and $G$ with that tolerance.
They take $D$ into itself since they preserve the plane and
fix every point of the plane outside $D$. At every new contact
with equal first coordinates the transition is locally given
by finitely many affine formulas. Indeed, it is the composition
of the first shift, an affine map and the
[inverse of the second shift](finite-affine-inverse.md).

For the current $F,G$, write
$$
 d(x,y)=\bigl(s(x)-s(y),w(x),w(y)\bigr).
$$
Cover the compact set of first members of contacts with
$d=0$ by finitely many open regions on which $G^{-1}F$
has finitely many affine formulas. For each formula $L$,
exclude the image of $x\mapsto d(x,Lx)$ if its linear
part is singular. Also exclude the images under this map
of the sets where $L$ equals another distinct formula.
All these excluded sets lie in finitely many proper affine
subspaces. For an offset outside them, any solution with
that offset in the chosen regions has a unique active
formula there, which by continuity and finiteness persists
on a neighbourhood. Its linear part satisfies the required
injectivity condition.

Choose such an offset $(a,b,c)$ arbitrarily small and translate
the two charts on neighbourhoods of $K$ by $(a,b,0)$ and
$(0,c,0)$ respectively. Each translation can be cut off in $U$
by multiplying its vector by a Lipschitz function equal to one
near $K$ and zero outside a compact subset of $U$. For small
vectors the added term is a strict contraction. By compactness,
for sufficiently small changes every new contact with equal first
coordinates uses the exact translations and occurs with its
translated source in one of the chosen regions. In the old
coordinates its offset is precisely $(a,b,c)$. Translations
preserve the linear part. Each new contact is therefore isolated
by the three independent equations, and compactness gives
finiteness.

Finally distinct contacts have distinct sources and distinct
targets since $F,G$ are injective. Choose disjoint small source
neighbourhoods and, separately, disjoint small target
neighbourhoods. In each matched pair of neighbourhoods translate
by the same small vector parallel to the $s$-axis, choosing
the resulting first coordinates distinct. Take the translations
exact on smaller neighbourhoods and cut them off as before.
For sufficiently small changes all contacts with equal first
coordinates stay within the smaller matched neighbourhoods.
Translating both arguments back to the preceding coordinates
preserves $d$ there, so each such contact comes from the unique
old solution in its neighbourhood.
$\blacksquare$
