---
name: Preparing two grids for comparison on the base of a cylinder
kind: general
concerns: {properties: [compact]}
status: lean
lean: TopologyByExample.FixedPointIndex.Sweep.Grid.prepare_of_two
---
## Statement

Let $m\ge2$, $E=\mathbb R^m\times\mathbb R$ and
$C=[-1/4,1/4]^m$. A grid has finitely many
[compact](../properties/compact.md) patches in $C$, each assigned
a dimension $k\in\{0,\ldots,m\}$. A $k$-patch lies in a finite
union of affine subspaces of dimension at most $k$. Distinct
$k$-patches intersect only in the union of patches of lower
dimension. Each $1$-patch is a nondegenerate segment whose
endpoints are singleton $0$-patches.

Call a nonempty family of grids refinable if for every grid in
it and every $2\le k<m$ there are grids in the family with the
same higher patches and arbitrarily small $k$-patches, each
contained in an old $k$-patch. Let $Q$ be a grid and $\mathcal P$
a refinable family. For a map $G$ of $E$, a contact from $A$ to
$B$ is an equality $G(x,0)=(y,0)$ with $x\in A$ and $y\in B$.

Let $H$ be a compactly supported homeomorphism of $E$. Given
$\varepsilon>0$ and an open set $O$ containing $C\times\{0\}$,
there are a grid $P\in\mathcal P$ and a homeomorphism $L$ of
$E$ fixing the complement of $O$ and moving every point by less
than $\varepsilon$ with the following properties. Write $G=LH$.

* At every contact from a $p$-patch of $P$ to a $q$-patch of
  $Q$ one has $p+q\ge m+1$.
* For $p+q=m+1$ and $2\le p<m$, each $p$-patch has contacts
  with at most one $q$-patch.
* For $p+q=m+1$ and $\min(p,q)=1$, the map $G$ is affine on a
  neighbourhood in $E$ of each contact point $(x,0)$.

## Proof

*Descending through the dimensions.* Identify the patches with
their copies at height zero. For $k=m,m-1,\ldots,0$, separate
the image of the union of source patches of dimension at most $k$
from the union of target patches of dimension at most $m-k$.
For $m\ge3$ use the
[disjunction theorem](manifold-disjunction-on-flats.md) in
dimension $m+1$. For $m=2$ use
[separation of chart lines](three-dimensional-chart-lines.md)
when $k=1$. When $k=0$ or $k=2$, one set is finite and the
other has empty interior. Move the finitely many points off it
in disjoint balls by small local translations, taking the inverse
change if it is the target set that is finite.
We can take the change arbitrarily
small and supported in a compact neighbourhood of the target
inside $O$. Disjointness for any previously separated compact
pair persists under all sufficiently small changes.

For $2\le k<m$, consider the inverse images of the target
$(m+1-k)$-patches on this source skeleton. They are pairwise
disjoint compact sets, since a point in two of them would give
a contact with a patch of dimension at most $m-k$. Refine at
dimension $k$ to make each new $k$-patch too small to meet two
of these sets. All the required noncontacts for this dimension
and the higher ones persist, since higher patches do not change.
We may now continue with $k-1$. This gives the first two
conclusions.

*Straightening the edge contacts.* Write $F$ for the current
homeomorphism. On one source edge choose a compact part $K$
containing all contacts with target $m$-patches in its relative
interior, with $F(K)\subset O$. We may work in an arbitrarily
small neighbourhood of $F(K)$. Indeed, no $0$-patch has a
contact. These patches contain both endpoints and every
intersection with another edge, so we can choose $K$ disjoint
from all other edges. We can also avoid the target edges,
since $1+1<m+1$. Compactness keeps new
contacts off the rest of the source edge for small changes.

For $m=2$ the [edge positioning theorem](three-dimensional-affine-edge.md)
now gives a small postcomposition making $F$ affine near every
contact of $K$ with the target plane. For $m\ge3$ we give
the construction next.

Parametrise the line of the edge by one of its nonconstant
coordinates $t$, and write $f(t)$ for the height of its image.
Choose a small $\eta>0$. On the compact part of $K$ where
$|f|\ge 2\eta$, the two signs occur on disjoint compact sets.
In their order along the line there are only finitely many
alternations, by positive separation. Between consecutive
opposite signs choose a zero of $f$, using the last point of
one sign and the first of the next. A polynomial $q$ with these
simple roots and a suitable overall sign agrees in sign with
$f$ wherever $|f|\ge2\eta$ on $K$. A constant suffices if
there is no alternation.

At each chosen zero $t_0$ belonging to $K$, install an affine
germ with the same value as $F$ and height on the line equal to
$2q'(t_0)(t-t_0)$. This model is a translation and a vertical
shear. Both can be realised near the point by compactly
supported homeomorphisms. For a translation use successive
small translations with a cutoff. For the shear first cut off
the shift in the horizontal variables and then taper it in
height so slowly that the height map stays strictly increasing.
Composing the model with $F^{-1}$ gives a compactly supported
map fixing the image point. Conjugating by a radial compression
about this point, equal to the identity near it, puts the
support in any prescribed ball without changing the germ.
Use disjoint balls of diameter less than $\eta$.

Write $F_1$ for the result and $u$ for its height on the edge.
Where $q>0$, raise $u$ if necessary to $\min(q,\eta)$, and
where $q<0$, lower it if necessary to $\max(q,-\eta)$. Leave
it unchanged at the zeros. This gives a continuous height $p$
on $K$ with exactly the prescribed zeros there. Near each zero
the installed slope makes the change unnecessary. Where
$|f|\ge2\eta$ the sign and magnitude already suffice. Elsewhere
the change has size at most $4\eta$.

Pull the desired height back to the source. With $\pi$ the
horizontal projection the map
$$
x\longmapsto F_1^{-1}\bigl(\pi F_1(x),p(t(x))\bigr)
$$
on $K$ is arbitrarily close to the inclusion. This follows
from uniform continuity of $F^{-1}$ and the displacement bound
on the changes and their inverses. It equals the inclusion
near each chosen zero.

Use [ambient approximation on lines](isotopy-approximation-near-lines.md)
to approximate this map by a small homeomorphism $g$ supported
near $K$. Before the final linear change of coordinates, the
norm of the approximating displacement is bounded pointwise by
the norm of the prescribed displacement. Thus every stationary
point of $K$ stays fixed. We can also keep the ambient germ at each
chosen zero fixed. Indeed, at each coordinate step the projection
omitting that coordinate embeds the current copy of $K$. The
projected closure of the parameters requiring a change misses
the finitely many protected projections. Multiply the coordinate
shift by a continuous cutoff equal to one on the former set and
zero near the latter. This retains strict monotonicity along
each coordinate line and gives the same approximation.

Now $F_1g$ has the installed affine germs, and has no other
height zeros on $K$ for sufficiently good approximation. On
fixed relative neighbourhoods of the chosen zeros the parameter
points stay fixed by $g$. On their compact complement $|p|$
has a positive lower bound. This change can be written as a
postcomposition of $F$, supported near $F(K)$, by conjugating
the source change.

Repeat for the finitely many source edges and then apply the
same argument to the inverse for target edges. The two types
of contacts are separated, so the latter adjustments can
avoid the former. The inverse of a homeomorphism affine near
a point is affine near its image. At every step the change can
be made small enough to preserve the required noncontacts and
to keep the total displacement below $\varepsilon$. $\blacksquare$
