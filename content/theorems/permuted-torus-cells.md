---
name: Finite cells for a torus bundle with permutation action
kind: general
concerns:
  properties: [compact, cw-complex, euler-characteristic-zero]
status: lean
lean: TopologyByExample.TwistedTorus.assemble
---
## Statement

Let $Y$ be a compact [CW-complex](../properties/cw-complex.md)
with [Euler characteristic zero](../properties/euler-characteristic-zero.md).
Suppose a group $\Gamma$ acts on a space $U$ by homeomorphisms and
$p\colon U\to Y$ is a quotient map whose fibres are the orbits.
Suppose every point of $U$ has a neighbourhood disjoint from its
translates by all nonidentity elements.

Let $\Gamma$ act by permutations $\rho(g)$ of a finite set $I$ and
write $(\sigma v)_{\sigma i}=v_i$ for the action on coordinates.
Put
$$
V=\left\{v\in\mathbb R^I:\sum_i v_i=0\right\},\qquad
L=V\cap\mathbb Z^I.
$$
Then the quotient of $U\times V$ by
$$
(u,v)\longmapsto(gu,\ell+\rho(g)v)
\qquad (g\in\Gamma,\ \ell\in L)
$$
is a compact CW-complex of Euler characteristic zero.

## Proof

*Separation.* Write $q$ for the quotient map from $U\times V$.
Both $p$ and $q$ are open, since the saturation of an open set is
a union of translates. On each open neighbourhood disjoint from
its nonidentity translates, $p$ is a homeomorphism to its image.
These neighbourhoods and their translates exhibit $p$ as a covering.

To separate two points of the quotient with different projections
to $Y$, use disjoint neighbourhoods in $Y$. Otherwise choose
representatives $(u,v)$ and $(u,w)$ with the same first coordinate.
Then $v-w\notin L$. Since $L$ is closed, $v$ and $w$ have
neighbourhoods whose pairwise differences avoid $L$. Multiply both
neighbourhoods by one open sheet about $u$ and apply $q$ to get
disjoint neighbourhoods.

*Cube slices.* For $v\in V$ write $r_i=v_i-\lfloor v_i\rfloor$
and label $v$ by
$$
 S=\{i:r_i>0\},\qquad m=\sum_i\lfloor v_i\rfloor.
$$
The labels are invariant under $L$. There are only finitely many
since $-|I|\le m\le0$. For each occurring label choose a point $v$
with that label and let
$$
 W_S=\{w\in V:w_i=0\text{ for }i\notin S\}.
$$
Take as open cell the translates $v+w$ with $w\in W_S$ and
$0<r_i+w_i<1$ for $i\in S$. These cells taken together contain
exactly one representative of each $L$-orbit. Indeed, for any
$y$ of the same label the integers $\lfloor v_i\rfloor-\lfloor y_i\rfloor$
sum to zero. Adding them to $y$ puts it in the cell and is the only
integral translation that gives the prescribed integer parts.

The allowed variations $w$ form an open bounded convex neighbourhood
of zero in $W_S$. Its closure is a closed disk of dimension
$d=\dim W_S$, with the given neighbourhood as interior. In linear
coordinates, rescale each ray by the distance to the boundary in
that direction. This distance is continuous and positive, being
the minimum of the positive bounds imposed by the coordinate
inequalities, with a bound tending to infinity as its direction
becomes parallel to the corresponding face. For $d=0$ take the
one-point disk.

Every boundary point has nonintegral support $T\subseteq S$ and
$\dim W_T<\dim W_S$. Otherwise $W_T=W_S$, so $w$ vanishes outside
$T$. Each coordinate of $v$ in $S$ then remains nonintegral if it
lies outside $T$, forcing $T=S$ and all the inequalities strict.
Permuting the coordinates preserves these dimensions.

*Product cells.* For each cell of $Y$ lift its characteristic disk
to $U$, using simple connectedness of the disk. Multiply this lift
by each of the fibre disks above and apply $q$. The product of the
two closed disks is a closed disk with interior the product of the
interiors, as is seen by using the maximum norm.

Each point lies in exactly one open cell with a unique parameter.
Its projection to $Y$ determines a base cell and parameter. There
is exactly one translate of its first coordinate equal to the
chosen lift there. The remaining ambiguity is translation by $L$,
which the open fibre cells resolve. On a product frontier at least
one factor drops in dimension. Changing the base lift can permute
the fibre coordinates but cannot increase their cell dimension.

There are finitely many base cells by compactness, hence finitely
many product disks. They give a continuous surjection from their
disjoint union to the Hausdorff quotient, so the quotient is compact
and has the weak topology of these disks. The interior parametrisations
are embeddings. Indeed, the image of a relatively closed subset of
an interior is obtained by taking its closure in the disk, mapping
that compact set into the quotient, then intersecting with the open
cell. No frontier point maps back into that cell.

The alternating cell sum factors as the product of the sums for the
base and the fibre, since the dimensions add. The base sum is zero.
Thus the total Euler characteristic vanishes. $\blacksquare$
