# Fixed points in uniquely arcwise connected plane continua

Hagopian's theorem gives an affirmative answer to Bing's question 4.
The result is C. L. Hagopian, *Uniquely arcwise connected plane continua
have the fixed-point property*, Trans. Amer. Math. Soc. **248** (1979),
85–104, [doi:10.1090/S0002-9947-1979-0521694-X](https://doi.org/10.1090/S0002-9947-1979-0521694-X).
The abstract indexed by OpenAlex confirms the result. Hagopian's survey
*The plane fixed-point problem* also discusses his later criterion
using the fundamental group. The original 1979 proof was not consulted.
The following argument was worked out independently for TBE-OP-0489.

**Theorem.** Suppose a compact Hausdorff path-connected space embeds
in the plane and at most one arc joins any two fixed endpoints.
Every continuous self-map has a fixed point.

Identify the space with its image $X$ in the complex plane. We construct
a compact connected space $Y$ projecting onto $X$ so that each self-map
of $X$ lifts to a self-map of $Y$. Its closed subsets have the circle
lifting property, implying hereditary unicoherence. We will rule out
a nondegenerate indecomposable subcontinuum of $Y$. The fixed-point
alternative for hereditarily unicoherent continua then finishes the proof.

## Arguments, barriers and real lifts

Write $D_p(z)$ for the direction of $z-p$, measured in turns in
$\mathbb R/\mathbb Z$. Write $W_A(z)$ for the real increment of
$D_{A(t)}(z)$ along a path $A$ from $o$ to $p$, for $z$ outside its
trace. By path lifting this is continuous, with residue $D_p-D_o$.
In particular punctures joined by a path in the complement of a set
have arguments differing by a liftable function on that set.

Conversely, if $p,q$ belong to a bounded open set $U$ and $D_p-D_q$
lifts on the complement of $U$, then $p,q$ can be joined in $U$.
Otherwise the open path component of $p$ has boundary in $U^c$ and
its closure misses $q$. On its boundary, extend the given lift to a
continuous real function on the plane by Tietze's theorem. Inside this
component add its residue to $D_q$, and outside keep $D_p$. This is a
continuous circle map on the entire plane, hence lifts, although it
agrees with $D_p$ on a large circle centred at $p$, a contradiction.
This also proves the same obstruction on the boundary of any bounded
open neighborhood of $p$ whose closure misses $q$.

Here is a lifting criterion. Let $K$ be compact in the plane and
$\pi:L\to K$ continuous. If $D_p\circ\pi$ lifts for all $p\notin K$,
so does $g\circ\pi$ for every continuous circle map $g$ on $K$.
It suffices to treat a dense set of punctures in $K^c$ by moving them
along short segments.

To prove it, extend $g$ by zero outside a large disk, then extend
the resulting unit vectors as a plane-valued function by Tietze.
Taking directions gives a circle map on a closed neighborhood $S$
of this enlarged domain. Cover the compact gap outside the interior
of $S$ by finitely many open disks missing $K$. Attach their closures
one at a time, allowing the map on $K$ to change by a function which
lifts after pullback. For a disk with centre $p$ and circumference $C$,
the current map on $C\cap S$ lifts after subtraction of $nD_p$ for
some integer $n$. Indeed, parametrize $C$ once by $[0,1]$ and lift the
map on the closed set of admissible parameters. This is possible by
subdividing into small intervals each carrying a local lift, adjusting
by integers at common endpoints. If both $0,1$ occur, let $n$ be the
difference of their values, otherwise use $0$. Subtracting $nt$ makes
the lift descend. Now subtract $nD_p$ on the part of $S$ outside the
open disk and extend the real lift on the common boundary into the disk.
At the end we have a circle map on the plane, which lifts, as required.

## The two banks of an arc

For any simple arc $A$ from $o$ to $p$ there is a real lift $u$ of
$D_p-D_o$ on its open subarc such that $W_A$ has precisely the two
limits $u(x),u(x)+1$ at each interior point $x$. Both limits persist
if observations are restricted to any dense set outside the arc.

Lift the direction of $A(t)-A(s)$ continuously to $F(s,t)$ on the
convex parameter region $s<t$, and set
$$
u(A(s))=F(s,1)-F(0,s)-1/2.
$$
At an observation point $z$ near a fixed interior arc point choose a
nearest point $A(s)$. The parameter tends to that of the fixed point by
compactness and injectivity. Write $r=|z-A(s)|$ and $G(t)$ for a lift
of the direction of $z-A(t)$. For $t\ne s$ the directions of $z-A(t)$
and $A(s)-A(t)$ differ by an acute angle, because the distance between
the two nonzero vectors is $r\le |z-A(t)|$. Thus on either side of $s$
we have
$$
G(t)=
\begin{cases}
 F(t,s)+k+e(t),& t<s,\\
 F(s,t)+1/2+l+e(t),&t>s,
\end{cases}
$$
where $k,l$ are integers constant on the indicated intervals and $e(t)$
is the signed principal difference with absolute value less than $1/4$.

Moving from $s$ in either direction, take the first parameters $a<s<b$
at which the distance to $A(s)$ reaches $r$. The two values $G(a),G(b)$
each differ from $G(s)$ by less than $1/4$, since throughout this
interval the vectors stay in the disk of radius $r$ about $z-A(s)$
and avoid zero. Also $F(a,s)$ and $F(s,b)$ each differ from $F(a,b)$
by less than $1/4$, by the same disk argument with the other endpoint
fixed. Combining these strict bounds gives $|1/2+l-k|<3/2$, so
$l-k\in\{-1,0\}$. Consequently $G(1)-G(0)$ is one of $u(A(s))$,
$u(A(s))+1$ up to the endpoint correction $e(1)-e(0)$ which tends
to zero.

Locally, therefore, $W_A$ equals one of two continuous branches of
$D_p-D_o$ differing by one. Indeed the differences from a local lift are
integers and the estimates confine them to the two choices. If only one
branch occurred near the interior point, $W_A$ would extend through a
short open subarc there. The remaining two closed subarcs are disjoint,
so a bounded open neighborhood of the first with closure missing the
second would have a lift on its boundary, contradicting the barrier
argument. Each branch thus occurs on open sets arbitrarily close to the
point, which proves the assertion for dense observation sets.

## Exterior arms and cut coordinates

Any two path-connected subsets of $X$ have path-connected intersection
when they meet. Erasing loops gives the unique arc between any two
distinct points in the intersection, contained in both sets. Call this
property of a path-connected set the arc tree property. It forces empty
interior in the plane, since a circle would supply two different arcs.

Choose $o$ far enough away that $D_o$ lifts on $X$ and choose one $p_i$
in each remaining path component of its complement, countably many since
these components are open. Join each chosen point to a nearest point of
$X$ by a straight arm. Different arms lie in different complementary
components except at their roots. The union $M$ of $X$ and all the arms
still has the arc tree property. Finite attachment preserves it by
retracting a terminal arm to its root. Any simple arc in $M$ can use only
the arms of its endpoints, for entering and leaving another would visit
its root twice. Indeed an arm outside its root is relatively open in $M$
and its closure meets the remainder only at the root. Hence the test of
unique arcs reduces to finite attachment. Use $E$ for $X$ with the arms
truncated at their midpoints.

A continuous circle map on an arc tree has a real representative
continuous on the image of each path. Lift from a root along each unique
arc. On a path-connected set with a continuous lift this agrees with
that lift up to a constant. To see this, adjoin the arc to one point of
the set, match lifts on their connected intersection, then compare with
each other root arc lying in that union. Local lifts and subdivision of
a path now give continuity on its image. On finite unions of arcs
continuity follows by gluing.

Write $A_i$ for the arc from $o$ to $p_i$ in $M$, $B_{ij}$ for the arc
from $p_j$ to $p_i$, and $W_i=W_{A_i}$. Then $W_i-W_j=W_{B_{ij}}$
outside $A_i\cup A_j$, by lifting on this finite tree. On $E$ take
pathwise representatives $u_i$ of $D_{p_i}-D_o$, normalized to the lower
bank of $A_i$ along $A_i\cap E$. Similarly normalize $u_{ij}$ along
$B_{ij}$. This is possible by connectedness of the relevant intersections.
The difference $N_{ij}=u_i-u_j-u_{ij}$ is a constant integer on $E$.

At each $x\in E$ take simultaneous limits of the $W_i(z)$ as $z\to x$
through $M^c$, writing the limits as $u_i(x)+b_i$. Such limits exist,
for instance by extending approach filters to ultrafilters and using
the local bank alternatives in each coordinate. Call $b$ an arrival
at $x$. It is a label, meaning
$$
 b_i\in\{0,1\},\qquad N_{ij}+b_i-b_j\in\{0,1\}\quad(i\ne j).
$$
For $x$ off the corresponding cut these bits equal $W_i(x)-u_i(x)$
or $W_{B_{ij}}(x)-u_{ij}(x)$ respectively. To see the bit bound off a
cut, join $x$ to a point of that cut in $E$ and follow the arc to its
first contact. The difference is constant until then and the two
limiting values give the bound. On a cut either value occurs among the
arrivals, since $M^c$ is dense.

The labels form a compact chain in coordinatewise order. A strict
increase in one coordinate and decrease in another would change
the corresponding pair bit by two. A nonzero difference of two
labels determines both labels uniquely. In fact a witnessing coordinate
forces the smaller label of either pair below the larger of the other.
At an unchanged coordinate both pairs must therefore use the same bit.
This works also on finite restrictions.

For finite $F$, say that $b$ is compatible at $x$ if an arrival there
agrees on $F$. Exactly the single and pair tests above off the respective
cuts are required. Indeed for each $i,j\in F$ we can find an arrival $d$
with $b_i\le d_i$ and $d_j\le b_j$. Only the case $b_i=1,b_j=0$
needs the pair test, using both possible banks on the cut. For each $i$
take the least of the finitely many witnesses as $j$ varies, then take
the greatest over $i$. The chain property gives an arrival with all
desired values. For empty $F$ any arrival suffices.

Compatibility persists along an arc between two compatible points of
$E$. The arc meets each test cut in an interval, and on the remaining
end pieces the tested difference is constant. Also an arc from a
compatible point of $X$ to the root $r$ of the anchor arm stays compatible
until and including its first encounter with the finite tree
$T_F=\{r\}\cup\bigcup_{i\in F} A_i$, since all test cuts lie inside it.

## Two compacta over the plane continuum

Put $Y$ equal to the closure of the canonical graph $(x,u(x))$ on
$X$, and $Z$ equal to the closure of $(z,W(z))$ on $M^c$, restricted
to points over $X$. Thus points of $Z$ over $x$ have coordinates
$u(x)+b$ for arrivals $b$ at $x$. Each coordinate is bounded near $X$
on $M^c$, by compactness of $X$ and the local bank alternatives. The
canonical coordinates are then bounded as well since the arrival bits
are bounded. So $Y,Z$ are compact metrizable. The canonical graph is
path connected, hence $Y$ is connected.

For a label $b$ let $I_F(b)$ be the closure in $Y$ of canonical points
compatible with $b$ on $F$, and put $I(b)=\bigcap_F I_F(b)$. These are
compact and connected if nonempty by propagation along arcs and directed
intersection. The finitely many $I_F(b)$ for fixed $F$ cover $Y$, since
each canonical point has some arrival. Every $y\in I_F(b)$ satisfies
$y+a\in Z$ for some label $a$ agreeing with $b$ on $F$, where addition
changes only the real coordinates. This holds on the defining graph and
passes to limits by compactness of the labels.

If $y$ is noncanonical, at most one label $a$ can put $y+a$ in $Z$,
since the nonzero vertical offset from the canonical value equals the
arrival label minus $a$. It follows that
$$
 y\in I(b) \quad\Longleftrightarrow\quad y+b\in Z
 \qquad (y\in Y).
$$
For the forward direction let the finite sets increase to all
coordinates. Conversely for noncanonical points use uniqueness of the
translation in each finite cover, and for canonical points use the
definition. Moreover two pieces with different restrictions on $F$
meet only on the canonical lift of $T_F\cap X$. Indeed their common
points must be canonical and off $T_F$ the observed coordinates on $F$
are unique.

## Lifting circle maps on closed subsets

A circle map on a closed subset of a finite arc tree lifts. For one
arc use the closed-subset interval argument above. Add each new arc
after extending the previous lift as a real function to the entire
previous tree. On the preassigned closed subset of the new arc together
with its intersection with the previous tree, use the prescribed map
and the old lift reduced modulo one. Their agreement gives a continuous
map on this closed part of the arc. Adjust its lift by an integer on
the connected overlap, then glue.

For a circle map $h$ on a closed subset $K$ of $Z$ or $Y$, it suffices
to lift one depending only on the base point and finitely many real
coordinates $F$. Indeed, extend the unit vectors of $h$ to the product
by Tietze, set all but finitely many real coordinates to zero, and
normalize the resulting vectors on $K$. The vector perturbation tends
uniformly to zero on $K$ by compactness, hence the difference from $h$
has a small continuous principal lift.

Over $T_F\cap X$ each of these finitely many real coordinates differs
from its canonical value by $-1$, $0$ or $1$, since each point of $Y$
can be translated into $Z$. This offset is continuous there because
the canonical lift is continuous on the finite tree. On each of the
finitely many resulting clopen pieces of the preimage in $K$, the
finite-coordinate map factors through a compact subset of the tree.
Lift there and extend the whole correction by Tietze. Subtracting its
residue, the remaining circle map is zero over $T_F\cap X$ and can
still be taken to depend on only the chosen finite coordinates, by
applying the extension on the finite projection.

On $Z$ the remaining map descends to a continuous circle map on the
compact plane projection of $K$, because off $T_F$ the coordinates on
$F$ are determined by the $W_i$. Its pullback lifts by the planar
criterion. In fact on $Y\cup Z$ every exterior argument lifts. The
anchor argument does by choice. Each real coordinate lifts the
difference of its tip argument and that of the anchor, so the path
comparison supplies the rest. The complement of $X$ is dense.

On $Y$ perform this descent on each $K\cap I_F(b)$ separately. Off
$T_F$ the relevant coordinates are $W_i-b_i$. Adjoin the entire
canonical lift of $T_F\cap X$ with value zero to each domain before
descent. By connectedness of this lifted tree, adjust the lifts by
integers to agree there. All overlaps are on the tree, so they glue.

This proves hereditary unicoherence of $Y,Z$. If two subcontinua meet
in a disconnected set, partition it into two disjoint nonempty closed
parts. On the union use the zero circle map on one continuum and a
real function taking values zero and one respectively on the two parts,
reduced modulo one, on the other. A lift would be constant on the first
and differ from the real function by a constant on the second, impossible.

Also, each continuous $f:X\to X$ lifts to a self-map of $Y$.
Lift each $(D_{p_i}-D_o)\circ f$ after projection from $Y$ using the
planar criterion. Normalize at the canonical lift of $r$ to agree
with $u_i(f(r))$. These lifts agree with $u_i\circ f$ on the entire
canonical graph by following paths from $r$. They define a continuous
map over $f$ preserving the canonical graph, hence also its closure.

## Indecomposable subcontinua and their contacts

Suppose $Y$ has a nondegenerate indecomposable subcontinuum $C$. For
each $F$ the intersections with the finitely many $I_F(b)$ are connected
by hereditary unicoherence. Proper subcontinua are nowhere dense in $C$,
so one piece contains $C$. The condition on $b$ is closed and persists
on passing to smaller $F$, so compactness of the label space gives one
$b$ with $C\subseteq I(b)$. Translate by $b$ and henceforth regard $C$
as embedded in $Z$. Its plane projection is nondegenerate since each fibre
has only finitely many possible values in each real coordinate. Fix $\epsilon>0$
smaller than the projected diameter of $C$.

A contact at $y\in C$ consists of a label $c$ and a continuum $K\subset Y$
containing the canonical root and $y-c$. It must meet $I_F(c)$ on the
canonically lifted finite tree over $T_F\cap X$ for every $F$, and be
a union of finitely many compact connected pieces, each of projected
diameter at most $\epsilon$. Such a contact exists. Take $c$ the arrival
label of $y$ and $K$ the canonical lift of an arc or path to the root.
Use first contact with each tree and subdivide into short pieces.
For each fixed bound $n$ on their number the contact relation on $(y,c)$
is compact. In the hyperspace of compact subsets of $Y$, connectedness
and the diameter bound are closed conditions, and finite union is
continuous. Each tree meeting condition is closed because it depends
on only finitely many label bits.

Associate to this contact the continuum
$H=(K\cap I(c))+c\subseteq Z$ containing $y$. Its intersection with
$C$ is connected by hereditary unicoherence and nowhere dense in $C$.
Indeed intersect the short pieces with $I(c)$, translate, and intersect
with $C$. Each intersection is connected by hereditary unicoherence
first of $Y$ and then of $Z$. The diameter bound prevents any from
covering $C$. Thus contacts in different composants of $C$ have
disjoint $H$'s. If two met, their union would meet $C$ in a connected
proper compact set through both contact points. These contacts also
have different labels. If labels agreed, apply the same argument with
the union of the two $K$'s, which meet at the canonical root.

Recall that points belong to the same composant if some proper
subcontinuum contains them both, and that in a nondegenerate metric
indecomposable continuum each composant is dense and meagre. For each
$n,F$ and each pattern on $F$, points of $C$ admitting a contact at
this bound with this pattern form a closed set. There are countably
many such sets. Discard all those with empty interior, and any prescribed
countably many composants. By Baire a point remains. For any one contact
there, each finite restriction of its label can be realized by a contact
in every composant, because the corresponding closed set has nonempty
interior.

Choose four such points in distinct composants, order their four
distinct labels increasingly, and take $F$ witnessing all three strict
comparisons. In one composant realize the first and third patterns
and join the corresponding contact points by a proper subcontinuum
$P$ of $C$. Do likewise for the second and fourth in another composant,
giving $Q$. Then
$$
 P\cup H_1\cup H_3,\qquad Q\cup H_2\cup H_4
$$
are disjoint, since each $H_i$ meets $C$ only in the composant of its
contact. For each contact replace $I(c)$ by $I_F(c)$ in its translated
set $H$. After increasing $F$ sufficiently the two resulting continua
are disjoint even when retaining just the plane and $F$ coordinates.
Otherwise pairs of points in these continua agreeing in the finite
projection would give a decreasing directed family of nonempty compact
sets. Its intersection contradicts the original disjointness. Each
resulting projected continuum lies in the closure of the graph of
the $W_i$, $i\in F$, over the plane slit along $T_F$, by the translation
description of $I_F(c)$.

## Why alternating tracks cannot occur

Write $T=T_F$. At each marked end, the translated witness meets the
lifted tree with the prescribed label. Choose its terminal arm as follows.
If all bits on $F$ equal one, choose the anchor. Otherwise take a zero
coordinate $i$ dominating every other zero coordinate of this label,
where domination means that $d_j\le d_i$ for every label $d$. This is
possible because the labels are a chain, making the coordinates totally
preordered. Every strictly larger pattern has bit one there, so the
four chosen arms $a,b,c,d$ are distinct and only $d$ can be the anchor.

The marked label is compatible at the midpoint of its terminal arm.
At the anchor midpoint every cut $A_i$ allows bit one, and the largest
of these finitely many arrivals works. For a zero coordinate $i$ chosen as above,
take arrivals with bit zero and one at $i$. All other bits are the
same in the two arrivals since the midpoint is off their cuts. The
arrival with bit zero at $i$ has all required zero bits by domination.
It also has all required one bits, since the other arrival is above the
marked label in the chain. By propagation, extend each contact over $T$
along the path to its midpoint using its fixed label. These extensions
are in the closure of the graph on the slit plane, and they are mutually
disjoint because the four restricted labels are distinct.

We need one local property of this graph. At a closure point over
$x\in E$, two sufficiently nearby graph points can be joined on the
graph within any preassigned neighborhood. Take a small disk around
$x$ missing the finitely many tips. For the plane projections $p,q$ of
two nearby graph points, lift $D_p-D_q$ on $T$, starting at the anchor
tip with its small principal value. Its changes to the other tips are
$W_i(p)-W_i(q)$, small since the points are close on the graph. The lift
therefore agrees with the small principal value at all tips. On the
part of each cut outside the disk this agreement persists, for all such
points can be reached from one of its endpoints while avoiding a fixed
smaller neighborhood of $x$. To see this, if $x$ is on the cut, take
a small parameter interval about its unique preimage whose image lies
in the disk. The two remaining compact subarcs avoid $x$. If the cut
misses $x$ use the whole cut. Thus the lift on $T$ pastes to the small
principal value outside the disk. The barrier criterion joins $p$ to
$q$ in the disk off $T$. Along this path the $W_i$ stay within the
prescribed bounds by choosing the disk small enough and using local
lifts of $D_{p_i}-D_o$.

Consequently a connected subset of the closure over $E$ can be followed
within any open neighborhood by graph paths approximating any two of
its points. The path component of sufficiently nearby graph points
in this neighborhood is locally constant along the connected set.

In each of the four complementary components choose an open
path-connected region $V_i$ containing the midpoint and tip, with
closure in that component. This is possible by shrinking around
the compact outer half of the arm. Use disjoint open neighborhoods
for the two main continua in the finite projection, and another pair
of disjoint open neighborhoods for the two groups of extensions.
Each neighborhood can avoid the closed regions for the opposite group,
since the main sets project into $X$ and each extension stays over
$X$ and its own arm. At each contact choose a small neighborhood
in which graph points can be joined inside both relevant larger
neighborhoods.

First follow the main continua by compact graph paths between the two
appropriate contact neighborhoods. Next follow each extension inside
its own larger neighborhood, additionally avoiding the opposite main
path. This is possible because the extensions project into $T$ while
the compact main paths miss $T$. Join at the contacts as arranged.
Projection is injective on the graph, so we have disjoint paths
$P',Q'$ in the slit plane joining $V_a$ to $V_c$ and $V_b$ to $V_d$
respectively, each missing the regions for the other path.

Complete $Q'$ inside $V_b,V_d$ to a path between tips $p_b,p_d$.
It misses $P'\cup V_a\cup V_c$ as well as the arc $J$ in $T\cap E$
joining midpoints $a,c$. Hence $D_{p_b}-D_{p_d}$ has a continuous real
lift on their union, by moving the puncture. On $P'\cup V_a\cup V_c$
it differs from $W_b-W_d$ by a constant, since this connected set misses
the two relevant cuts. On $J$ it differs from $u_b-u_d$ by a constant.
Use $W_d=u_d=0$ if $d$ is the anchor. Thus
$$
 (W_b-W_d)-(u_b-u_d)
$$
takes the same value at midpoints $a,c$. But at each midpoint it is
the difference of the corresponding bits of the compatible label.
Bit $b$ changes from zero to one between the first and third contacts,
whereas bit $d$ remains zero, interpreting the anchor coordinate as
zero. This contradiction excludes $C$.

The lifted self-map of the compact connected hereditarily unicoherent
space $Y$ now has a fixed point by the fixed-point alternative: a
continuous self-map of a hereditarily unicoherent continuum has a fixed
point or sends some point of a nondegenerate indecomposable subcontinuum
back into it. That theorem is Deklan Webster's, from the solution of
TBE-OP-0250 (`Theorems/SubcontinuumMaps.lean`). The projection of the
fixed point is a fixed point of the original map on $X$.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
