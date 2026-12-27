# A locally connected separator of three-space with the fixed-point property

## Claim and provenance

The target is the negation of
`TopologyByExample.OpenProblems.PearlTopologyProceedings2.RudinG7BorsukLocallyConnectedSeparatingR3NoFpp`
(TBE-OP-3373). We construct a compact locally connected subset of
$\mathbb R^3$ with disconnected complement and exhibit a fixed point
of each continuous self-map. The original statement uses the function space on three
indices. We can work with a triple of reals in the maximum norm and
transport along the coordinate homeomorphism.

P. Minc, *Fixed points and locally connected cyclic continua in $E^3$*,
Fundamenta Mathematicae **107** (1980), 1–20, [EuDML 211119](https://eudml.org/doc/211119),
answers the question. I checked the original scan, in particular the
construction, §3 pp. 5–9, the obstruction, Lemma 4.4 and Corollary 4.4,
pp. 14–18, and the conclusion, Lemma 5.1 and Theorem 5.2, pp. 18–20.
The argument below is inspired by Minc's interlacing channels tending
to an interval and the use of spherical maps. We give an independent
construction and proof. We do not claim an identification of the two
examples. In place of the noncommutative obstruction and Lefschetz
argument one can use two cut surfaces and elementary parity on grids.

## 1. Two moving holes

Write coordinates as $(x,y,z)$. Let $C=[-3,3]^3$ and
$J=[-1,1]\times\{0\}^2$. For $z>0$ put
$$
 s=\min(z,1),\quad r=s/16,\qquad t=1/s-1.
$$
Choose piecewise linear functions $X_U,X_V,Y$ of period $8$ on the time
line by linearly interpolating the following table.

| time | 0 | 1 | 3 | 4 | 5 | 6 | 7 | 8 |
|:----:|--:|--:|--:|--:|--:|--:|--:|--:|
| $X_U$ | $-1$ | $1/4$ | $1/4$ | $-1$ | $-1$ | $1$ | $-1$ | $-1$ |
| $X_V$ | $1$ | $-1/4$ | $-1/4$ | $1$ | $-1$ | $1$ | $1$ | $1$ |
| $Y$ | $1$ | $1$ | $-1$ | $-1$ | $-1$ | $-1$ | $-1$ | $1$ |

At height $z$ take two open squares of radius $r$ about the centres
$$
 u(z)=(X_U(t),sY(t)),\qquad v(z)=(X_V(t),-sY(t)).
$$
Their closures are disjoint. Either $|Y|=1$ or the horizontal separation
is at least $1/2$. Let $U$ be the union of the first squares over $0<z<1$,
and $V$ the union of the second over $0<z<6$. Our desired space is
$$
 K = C\setminus(U\cup V).
$$
Both tubes are open and disjoint, $U\subset C$ and nonempty. Thus $K$
is compact and its complement is disconnected, separated as $U$ and
$V\cup C^c$. Every point $j$ of $J$ is approached by both closed squares
simultaneously. Indeed take times of the form $8n+a$, $a\in[5,6]$
chosen so that both horizontal coordinates equal that of $j$. Both
radii and both vertical-plane coordinates $sY,-sY$ tend to zero.

### Local topology

At a point $q\in K\setminus J$, $K$ is a neighborhood retract (relative
to $C$). If $q$ has nonpositive height then it has a neighborhood missing
both tubes, because the only possible limit points of the tubes at
height zero lie in $J$. At positive height choose $0<a<\min(1,q_z)$. By
separation of the closed squares and continuity, a neighborhood of $q$
meets at most one tube. Write its centre as $c(z)$ and upper end as
$h\in\{1,6\}$. For $a<z$ change coordinates to
$$
 w=\left(\frac{(x,y)-c(z)}{r(z)}, \frac{2z-a-h}{h-a}\right).
$$
This straightens the portion at $a<z<h$ of the
open tube to the open unit cube. In these coordinates $q$ has norm
at least one. Retract a neighborhood of it via
$w\mapsto w/\min(1,\|w\|_\infty)$ and change back. The map is
continuous near $q$, fixes $K$ there, stays at height $>a$ close enough
to $q$, avoids the straightened tube and by continuity the other tube.
It takes points of $C$ back into $C$. Indeed a moved point has new
horizontal coordinates bounded by $1+1/16$, and for $h=1$ its height
is at most 1. For $h=6$ its normalized third coordinate was nonpositive
for $z\le3$, so the new height is no greater than the old height.
The images of sufficiently small relative balls give arbitrarily small
connected neighborhoods in $K$.

At $j\in J$, take small $d>0$. Every point of $K$ within distance $d$
of $j$ can be joined to $j$ in $K$ within distance $3d$. The assertion
is clear in nonpositive heights. At positive height $z<d$, move
parallel to the $y$-axis to $y=2d$ or $y=-2d$. If both directions
are blocked, one square obstructs each, so neither meets the horizontal
line through the point parallel to the $x$-axis. First move along that
line a distance $d$ to the right to leave the horizontal projections
of both squares. Indeed both intervals contain the starting abscissa
and have length at most $d/8$. Then the
move to $y=2d$ is possible. Now descend to height zero, where we can
join to $j$. Thus the component of $j$ in every neighborhood contains
a neighborhood, proving local connectedness.

## 2. Parity on a double square

Use two copies of the unit square $I^2$ matched on their whole
boundary. A map on this double square consists of two continuous
maps agreeing along the boundary. We work with coefficients in
$\mathbb F_2$. On each $N$ by $N$ grid orient edges rightwards and
upwards. For a function $p$ of the vertices put $dp(uv)=p(u)+p(v)$.
A 1-cochain is a function $A$ of oriented edges. On a little square
with vertices $a,b,c,d$ in the order lower left, lower right, upper
left, upper right, write
$$
 dA=A(ab)+A(bd)+A(ac)+A(cd),\qquad
 A\cup B=A(ab)B(bd)+A(ac)B(cd).
$$
A function multiplying a cochain on the left is evaluated at the
initial vertex, on the right at the terminal vertex. In particular
$d^2=0$, $d(p A)=dp\cup A+p\,dA$ and
$d(A p)=dA\,p+A\cup dp$. Summing $dA$ over an entire grid leaves
only the boundary edges. In a double square with matching boundary
values even those edges cancel.

For a map $F=(F_x,F_y,F_z)$ on the double square avoiding zero, let
$p,q,r$ indicate the nonnegative signs of its three coordinates, and
put
$$
 D_N(F) = \sum p\,dq\cup dr
$$
over all small squares on both sheets. The assertion that $F$ has
parity $e$ means $D_N(F)=e$ for all sufficiently large $N$.

Parity is invariant under homotopies avoiding zero. For sufficiently
fine spatial and temporal subdivisions, on each little space-time
cube one of the coordinates has constant sign by compactness and
continuity. Between two consecutive temporal layers change the three
sign functions one at a time. Changing $p$ has no effect on a little
square, since either $p$ is unchanged or $q$ or $r$ is constant there.
Changing $q$ to $q'$ changes the summand by $d(p(q+q')dr)$, as is
seen immediately in each of the same three cases. Changing $r$ to
$r'$ gives $d(p(dq)(r+r'))$. These differences sum to zero.

A particular double square $W$ lies on the boundary of the standard
cube. For square coordinates $a,b\in[0,1]$, put $u=2a-1$, $v=2b-1$,
$h=\max(|u|,|v|)$ and normalize
$$
 W_\pm(a,b) = (\pm(1-h),u,v)/\max(1-h,h).
$$
Its parity is one. The differences of signs of $u,v$ contribute only
to the single grid square crossing both sign changes. For $N$
sufficiently large its lower left corner is in the interior, so the
two signs in the first coordinate there are different.

## 3. A finite bound on independent crossings

Fix a coarse subdivision with $N$ intervals in each direction and
refine each interval into $m$ equal steps. Consider matching cochains
$A,B$ on this fine double grid. Assume in each coarse square that
either $A=0$ throughout, or $B=0$ throughout, or both are closed
($dA=dB=0$ on all its small squares). Assume also that the sum of
$A$ on each coarse edge is zero.

Then $\sum A\cup B=0$. On each coarse square the sum equals the sum,
over its four edges subdivided into $m$ steps, of the expression
$$
 H(A,B) = \sum_{i<m}\left(\sum_{j<i} A_j\right) B_i.
$$
This is immediate if either cochain vanishes. Otherwise $A=dp$ on
that square, where $p$ at a vertex is the sum of $A$ on a path along
the bottom edge and then vertically to that vertex. The identity
$dp=A$ follows by summing $dA=0$ along one column. All four corners
have $p=0$ by the edge assumption. Thus $A\cup B=d(p B)$, and the
formula follows by summing along the four edges. Finally the edge
expressions cancel across the whole double square.

In particular, for fixed $N$, the matrix of pairings
$\sum A_n\cup B_k$ cannot be the identity for arbitrarily many
indices if in each coarse square every pair meets the local condition
with the same choice of alternative. Indeed only finitely many
signatures of sums of $A_n$ on the coarse edges are possible. If
$A_n,A_{n'}$ have the same signature with $n\ne n'$, use the lemma
on $A=A_n+A_{n'}$, $B=B_n$.

## 4. No spherical map detects the two channels differently

Let $F$ be any map on the double square with values in $K$. Define
the parity at $w\notin K$ using $D_N(w-F)$. The parity at points
of the centre of $V$ is zero, by moving up that centre to height 4
where the third sign is constant. Suppose the parity at some point
of the centre of $U$ is one, hence also one at every point on that
centre by homotopy. We derive a contradiction.

For each $n\ge1$ use the closed slab of heights corresponding to the
times $[8n,8n+4]$. These slabs are disjoint. On points of $K$ put
$$
 a=\mathbf1_{u_y(z)-y\ge0},\qquad b=\mathbf1_{v_y(z)-y\ge0}.
$$
The values for nonpositive heights do not matter. Define $A_n$ on
an edge by $da$ if its initial image is in the slab and satisfies
$x\le u_x(z)$, and zero otherwise. Define $B_n$ by $db$ with
$x\ge v_x(z)$. Geometrically these count crossings of the two
outward cuts from the channels.

At every point of $K$, in a sufficiently small neighborhood the
following hold for every little square with images there.

* $A_n$ vanishes on edges locally if $x>1/4$, and $B_n$ if $x<-1/4$.
  The first cochain is closed locally if $x>-1$, and the second if
  $x<1$. To see the first closedness statement, at a point not at an
  end height of the slab the mask is locally constant unless
  $x=u_x(z)$ within the slab. In the exceptional case $a$ is locally
  constant by exclusion of the tube. At an end height $u_x=-1$, so
  the mask is locally zero if $x>-1$. The other statement follows
  the same way.
* $A_n\cup B_k=0$ locally for $n\ne k$, by disjointness of the closed
  slabs.
* Set $c=8n+3$, $z_n=1/c$. In the middle of the slab the abscissae
  of the two centres are $1/4,-1/4$, and $u_y=c(z-z_n)=-v_y$.
  The only place both cuts can be active in every neighborhood is
  the line $z=z_n,\ y=0,\ -1/4\le x\le1/4$. The endpoints lie in
  the deleted squares. Near the remaining points both masks are one.
  It follows locally that $A_n\cup B_n$ is the sum of the two degree
  summands for the maps
  $$
    (\pm1/4-x,\ c(z-z_n)-y,\ -c(z-z_n)-y).
  $$
  Indeed the two last signs are those used in $a,b$ near the middle
  line, and away from the line either one of the two signs is locally
  constant or the first signs agree. These maps correspond to the
  degree tests at the two centres after applying the invertible
  linear map $(X,Y,Z)\mapsto(X,Y-cZ,Y+cZ)$. This change preserves
  parity since the straight interpolation from the identity is
  invertible throughout.

Choose $N$ so the $x$-coordinate of $F$ oscillates by less than
$1/4$ in any coarse square. A square near the left extreme uses
$B=0$, one near the right uses $A=0$, and the others use closedness.
For any finite list of indices choose $m$ large enough so that all
the local computations above apply to the fine squares, and so that
all uses of homotopy have stabilized at this mesh. This is possible
by compactness, taking a subdivision fine enough in the domains of
both maps. Then $\sum A_n\cup B_k$ is the identity matrix on the
given list. This contradicts §3 for a list longer than the number
of signatures.

## 5. A fixed-point-free map would supply such a spherical map

Suppose $f:K\to K$ is continuous without fixed points. Some $j\in J$
has $q=f(j)\notin J$, by the intermediate value theorem. By §1 there
is a neighborhood retraction at $q$. Thus $f$ extends to a continuous
$g:C\to C$ taking a neighborhood of $j$ into $K$. For example first
extend coordinatewise by Tietze. Restrict to $K$ and a small closed
neighborhood of $j$ on which the extension can be composed with the
retraction. These prescriptions agree on the overlap. Extend once
more coordinatewise to $C$. The fixed set of $g$ in $C$ is compact,
disjoint from $K$, and therefore has height bounded away from zero.
Choose $0<a<1$ so small that all fixed points have height $>a$ and
both closed squares at height $a$ lie in the chosen neighborhood of $j$.

In $C$ retract the portion of $V$ at $z\ge a$ to its sides and
bottom, leaving the rest fixed. In cylinder coordinates
$$
 w=((x,y)-v(z))/r(z),\qquad t=2(z-a)/(6-a)
$$
this is the projection from $(0,1)$ in the $w,t$ space. For
$\|w\|_\infty\le1$, $0\le t\le 2(3-a)/(6-a)<1$, multiply $w$
and $t-1$ by $1/\max(\|w\|_\infty,1-t)$. This is continuous,
the resulting
$t$ lies between zero and the original $t$, and either $t$ becomes
zero or $w$ reaches the side. Composing with $g$ gives a continuous
$G:C\to C$. Points changed by the projection are in $V$ and have
$G$-image in $K$, since the sides belong to $K$ and the bottom was
chosen in the prescribed neighborhood. Thus all fixed points of $G$
lie in the portion of $U$ with $a<z<1$. On the entire boundary of
this portion $G$ has values in $K$, by the same properties of the
corresponding sides and bottom, and the top lies in $K$ as well.
Extend $G$ to the whole space with values in $C$ by clamping each
coordinate to $[-3,3]$ first.

Let $H$ be the inverse coordinate change of §1 for $c=u$, $h=1$,
extended to a homeomorphism of all of three-space by evaluating
the horizontal centre and radius at $\max(a,z)$. Then $H$ takes
the open unit cube to the truncated portion of $U$. The map
$F=G\circ H\circ W$ on the double square has values in $K$.
Compute its parity at $H(0)$ using the following homotopies avoiding
zero.
* The map $H(0)-F$ deforms to $H(W)-F$ by expanding $0$ to $W$ before
  applying $H$. Before the end its first term lies in $U$ and its
  second in $K$. At the end there is no fixed point on the boundary.
* The latter map deforms to $H(RW)-G(H(RW))$ by expanding $W$ radially
  to $RW$. No fixed point is encountered outside the open cube in
  these coordinates. Take $R>1$ so large that $H(RW)$ misses $C$,
  using compactness of $H^{-1}(C)$.
* Replace the subtracted term by $H(0)$ by a straight homotopy in $C$.
  Finally $H(RW)-H(0)$ deforms linearly to $W$ without meeting zero.
  If the third coordinate of $W$ is nonzero the third coordinates have
  the same strict sign. If it is zero the horizontal difference is a
  positive multiple of the horizontal part of $W$.

By §2 the parity at $H(0)$ is one. This contradicts §4, proving the
fixed-point property.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
