# Two tests of the Cantor obstruction

**Research note, 18 December 2026.** Informal constructions for the
[second-countable crossing question](second-countable-crossings.md).
Both examples below work in ZFC. They are compact Hausdorff, connected,
locally connected, first countable and separable. Both admit an open
continuous map onto the interval with metrizable path connected fibres.
Both have an uncountable discrete subspace, so neither is perfectly
normal. In particular neither gives a Volume 1 witness.

* In the first example every connected second-countable subspace
  lies in a single fibre. There is a Cantor set which is a retract of
  every second-countable subspace containing it.
* The second has weight $\aleph_1$. Inside every connected open set
  any two points lie in a connected second-countable subspace of that
  open set. Yet every path stays in one fibre.

The distinction explains two difficulties in using the Cantor test.
A continuous open projection with very nice fibres does not by itself
supply the representatives required by the
[compact lift construction](compact-lifts-and-crossings.md).
And the passage from local second-countable crossings to paths uses
more than first countability, separability and a weight bound.

## 1. A common construction

Write $I=[0,1]$, take a fixed Cantor set $H\subseteq I$ and choose
pairwise disjoint Cantor sets $C_j\subseteq I\setminus H$ such that
each nonempty open interval contains one of the $C_j$. Use one
closed nondegenerate subinterval inside each rational open interval,
chosen off $H$ and the finitely many earlier Cantor sets. In that
subinterval take an affine copy of the Cantor set with base-five
digits $0,2,4$. Label its members by $x\in 3^{\mathbb N}$, using the
digits $0,1,2$ in increasing order, and write $t_{j,x}$ for the
corresponding point.

For each $j$ designate some of the labels as markers. Let $E$ be
the set of all marked points of the interval. Use the compact metric
product
$$
B=I\times Q\times R,\qquad
Q=\prod_{j,s}\mathbb D,\qquad R=I^{\mathbb N},
$$
where $\mathbb D$ is the closed unit disk in the plane and $s$ runs
through finite ternary words, including the empty word. Write
$(t,u,r)$ for a point and $u_{j,s}$ for a disk coordinate. The
coordinates in $R$ do not enter the following functions.

Use the map $q:\mathbb D\to S^2$ given in polar coordinates by
$$
q(\rho,\theta)=(\sin(\pi\rho)\cos\theta,\ \sin(\pi\rho)\sin\theta,\
\cos(\pi\rho)).
$$
This is a continuous surjection with connected fibres, collapsing
the boundary to the south pole. Set $g_0=g_2=q$ and $g_1=-q$.
Write $g_i=R_i q J_i$ with $J_i$ orthogonal on the disk and
$R_i$ a rotation of the sphere. For $i=1$ reflect the first planar
coordinate, then rotate about the first spatial axis by $\pi$.
Use identities in the other cases.

### The extra coordinates

For each $e=t_{j,x}\in E$ construct a continuous
$$
h_e:(I\setminus\{e\})\times Q\longrightarrow S^2.
$$
For $y\ne x$ in the same Cantor set, let $s$ be the longest common
prefix and $i$ the next digit of $x$. Require
$$
h_e(t_{j,y},u)=g_i(u_{j,s}).
\tag{1}
$$
At the midpoint $m_{j,s}$ of the gap between children 0 and 1 of
the cylinder $s$, require the same formula for every marker in either
of these two children. Thus at that time the two corresponding
coordinates of any such opposite pair are antipodes.

Here are details of the interpolation, since arbitrary interpolation
can spoil local connectedness. For a fixed $e$, use the prescription
on $C_j\setminus\{e\}$ and on just the midpoints specified for this
$e$. The data are locally constant as formulas on this relatively
closed subset of $I\setminus\{e\}$. Near $e$ the indices of the disk
coordinates used escape every finite set. On an intervening interval
with prescribed values at both ends, equal formulas can be held
constant. Distinct formulas use distinct disk coordinates since $x$
is fixed. Interpolate by
$$
R(v)q\left((1-v)J_i u_{j,s}+vJ_{i'}u_{j,s'}\right),
\qquad 0\leq v\leq1,
$$
with $v$ the affine parameter and $R(v)$ a continuous rotation from
$R_i$ to $R_{i'}$. Use the nearest formula on an exterior interval
away from $e$. If a complementary interval has $e$ as an end, first
insert a sequence of prescription points tending to $e$ from inside
this interval, using successive longer prefixes of $x$ and their
corresponding next digits. This includes the case where $e$ is
an extreme point of $C_j$. These instructions give continuity off
$e$ and the same escape of indices from both sides of $e$.

For fixed $t\ne e$, holding unused coordinates fixed, $h_e(t,-)$
maps the one or two active disks onto the sphere with connected
fibres. Indeed the affine map onto the disk has convex fibres, and
$q$ has connected fibres. Closed surjections with connected fibres
pull back connected sets to connected sets.

### The space and its local topology

In $B\times(S^2)^E$ impose the equations
$$
z_e=h_e(t,u)\quad\text{whenever }t\ne e.
$$
Call the resulting space $X_E$ and write $\pi$ for the time coordinate.
The equations define a closed subspace since each violation is open.
There is just one free sphere at a marked time and none at other
times. Each time fibre is therefore homeomorphic to $Q\times R$ or
$Q\times R\times S^2$. Compactness and closed monotonicity of $\pi$
give connectedness. First countability follows by retaining the base
coordinates and at most the one free sphere at the point in question.
The projection to these coordinates is closed with singleton fibre
at that point.

At an unmarked time every basic neighbourhood can be refined to
the full preimage of a product box in $B$ with interval and convex
factors. At $e\in E$, use such a box and impose in addition
$z_e\in U$ for a connected open spherical neighbourhood $U$.
Shrink the time interval so all disks active for $h_e$ away from $e$
are unrestricted in the box. The escape property permits this.
All other finitely many restrictions can first be handled by
continuity off their own marked times. These neighbourhoods project
onto their whole time intervals, proving openness of $\pi$.

Each indicated neighbourhood is connected. For the version with a
sphere restriction, first retain only the coordinates in $B$ and
$z_e$. The constrained part of this image over each nearby time
$t\ne e$ is connected, by the interpolation property and convexity
of the other factors. The part at $e$ is connected too. The open
projection to time on this neighbourhood is a quotient map with
connected fibres, so the neighbourhood in the retained coordinates
is connected. The projection forgetting the other sphere coordinates
is closed and monotone on the whole compact space, so its full preimage
is connected. The version without a sphere restriction follows
directly by forgetting every sphere. Hence $X_E$ is locally connected.

There is a countable dense set of unmarked times since the union
of the $C_j$ is meagre. Take countable dense sets in those fibres.
Their union is dense by openness, proving separability.

## 2. The full ternary example

Mark all points of every $C_j$. We claim that for every second-countable
subspace $T$ the set $\pi[T]\cap C_j$ is meagre in $C_j$, for each $j$.

Choose one $b_x\in T$ over each attained label in $C_j$. Take a
countable relative base of $T$ and a finite cover of $S^2$ by open
sets containing no antipodal pair. For each $x$ choose a base
neighbourhood $V_x$ of $b_x$ on which the $t_{j,x}$ sphere coordinate
lies in one such set $U_x$. Group labels by the two choices $V_x,U_x$.
If any group were dense in a cylinder $s$, it would meet all three
children. Take labels $x_0,x_1,x_2$ in those respective children.
On the point $b_{x_2}$ the two coordinates belonging to $x_0,x_1$
are antipodal by (1), yet must both be in the same $U_x$ since the
three base neighbourhoods coincide. This is impossible. Each group
is nowhere dense, proving the claim.

Consequently $\pi[T]$ contains no nondegenerate interval. If $T$ is
connected it lies in one time fibre. Fix constant $u,r$ over the
original unmarked $H$. The unique lifts form a Cantor set $H'$,
by continuity of every coordinate on $H$. Whenever $T$ contains
$H'$, clopens in $T$ separate any two points of $H'$ by cutting
at an omitted time between them. Thus $H'$ is a retract of $T$ by
the [clopen extension argument](second-countable-crossings.md).

## 3. No path changes time

The same argument about paths works with far fewer markers. For each
$j$ it suffices that uncountably many labels in the binary subtree
$2^{\mathbb N}$ be marked. Suppose the time of a path varied. Restrict
and reverse as necessary to travel from below to above a whole $C_j$.
For each marked binary label $x$ take the first parameter $\tau_x$
at its time. These parameters are strictly ordered by the times.

For each $x$ choose a rational relative interval about $\tau_x$
on which its own sphere coordinate lies in one open set of the
finite cover above. Two distinct labels have the same choices.
Their first split is between children 0 and 1 of some $s$.
Between the two parameters the path visits $m_{j,s}$, at which
the two coordinates are antipodes. This contradicts the common
choice of spherical set.

## 4. Why this does not give perfect normality

Fix one $C_j$ with uncountably many markers. Over each of its
markers take $u$ constantly the disk centre, $r$ constant and the
free sphere coordinate equal to a fixed equatorial point. On every
other selected point the coordinate belonging to that marker is
a pole by (1). These points form an uncountable discrete subspace.
This violates hereditary Lindelöfness, which is necessary for perfect
normality of a compact Hausdorff space.

There is a second check on the full ternary example. In the setting
of the [projection arguments](locally-connected-separating-fibres.md),
every continuous map from $X$ onto a compact metric space $Y$ has a
second-countable subspace mapping onto a comeagre subset of $Y$.
Indeed take a minimal closed subspace mapping onto $Y$ and choose
a countable dense subset of it. The map is irreducible there. The
points with singleton fibres over a sufficiently late countable
projection form a dense Polish subspace of this closed subspace.
Its complement is a countable union of closed nowhere dense sets
whose images are nowhere dense by irreducibility. The argument works
also after restricting to the full inverse image of any closed subset
of $Y$. Thus the meagreness conclusion of §2 on a whole Cantor set
is itself ruled out.

## 5. The binary example at weight $\aleph_1$

Now mark exactly $\aleph_1$ labels in the binary subtree of each
$C_j$, and no others. Write $P_j$ for the **whole closed binary
subtree** in the interval, including its unmarked labels. The weight
is at most $\aleph_1$ by the product description and at least
$\aleph_1$ by the discrete set above. Section 3 still prohibits
every path changing time.

We show that in any connected open $W$ two prescribed points can
be joined by a connected second-countable subspace of $W$.

### Crossing a product box

Take a closed nondegenerate time interval $L$ and open convex product
boxes in $Q,R$, with only finitely many coordinates restricted. Work
in their full inverse image over $L$. We may reserve one unused
interval coordinate of $R$ at a constant value for later use. Choose
a different unused coordinate of $R$ and call its value the height.
Fix all other $R$ coordinates inside the box.

Over $A_j=L\cap P_j$ construct a compact lift at height $1/(j+1)$,
indexing from $j=0$. At a label $y$ set the unrestricted disk
coordinate $u_{j,s}$, for every prefix $s$ of $y$, so that
$$
g_{1-y(|s|)}(u_{j,s})=N
$$
where $N$ is the north pole and digits start at index zero.
Use one fixed preimage for each of the two possibilities and use
constant values on the other disks, respecting the finite restrictions.
At a marked time take the free sphere value $N$. This is a continuous
lift. Each disk coordinate is locally constant on the binary labels.
For a fixed marker $x$, nearby different binary labels have a long
common prefix with $x$, and the next digit of $x$ is exactly the
opposite digit used in this rule. The finite restrictions eventually
do not matter. Equation (1) gives the required continuity at $x$.
Coordinates of other Cantor sets are continuous automatically.

At all remaining times of $L$ take one lift with fixed base coordinates
in the boxes and height zero. These times are unmarked. Over a gap
endpoint $a\in A_j$ take a sequence inside the gap approaching $a$
and missing every $P_k$. This is possible by Baire, since the $P_k$
are closed nowhere dense. Pass to a subsequential limit of the
height-zero lifts. At time $a$ join the limit to the compact lift
over $A_j$. First change the disks and any free sphere as necessary
at height zero, then vary only the height up to $1/(j+1)$. These
changes are paths inside the fibre since the allowed disk box is
convex and any free sphere is path connected.

The union of the chosen points and these countably many attachments
is connected. A clopen colouring induces a colouring of $L$ continuous
on every $A_j$. It is continuous at every time outside their union
since the positive heights of distinct $A_j$ tend to zero and the
disk coordinates of their lifts can differ from the fixed default
only in their respective blocks $j$. Here we choose the same defaults
throughout, including the height-zero lifts. At an unmarked time
convergence in the base already gives convergence in $X_E$.
Thus the Baire argument at gap endpoints from
[the compact lift lemma](compact-lifts-and-crossings.md) applies
unchanged.

We check second countability separately, because the countable union
argument for perfectly normal compacta is unavailable. Project to
$B$ together with the sphere coordinates of the countably many
marked attachment times. At a marked time $e$ outside this list the
only selected point over $e$ is on its compact lift, say over $A_j$.
Near that point in the projected subspace the height stays bounded
away from zero, so only finitely many blocks can occur. The other
blocks have closed time sets disjoint from $A_j$, so can be excluded.
At positive height on block $j$ even the attachments agree with the
compact lift in all disk and sphere coordinates. Thus $z_e$ is a
continuous function on this projected subspace, including at its
own marked time. Away from that time it is given by $h_e$. This
proves the projection is an embedding. We can include the entire
allowed fibres at either end of $L$ by retaining the corresponding
sphere coordinates as well. The argument away from those two times
is unchanged.

### Passing to connected open sets

Here are the gluing details. They prevent a countable union of the
constructed sets from inadvertently introducing a finer topology.

In a basic neighbourhood from §1 with a restriction on $z_e$, every
allowed time slice is connected, and its topology is metrizable.
On the time interval away from $e$, every time has a smaller
interval about it over which an unrestricted product box as in the
preceding construction lies in the neighbourhood. Choose an allowed
base point at that time and use continuity of $h_e$ off $e$.
The same assertion needs no exception when there is no sphere
restriction.

To join two different times in this neighbourhood, subdivide the
closed interval between them into closed pieces with disjoint
interiors, each in one of these smaller intervals. Use finitely
many pieces on compact intervals away from $e$. If $e$ occurs, do
this on successive compact intervals up to $e$ on either side, with
division points tending to $e$. Only $e$ can be an accumulation
point of division points. Cross each piece by the product box
construction. At division points and the prescribed times include
the whole allowed slice of the original neighbourhood. If $e$ occurs,
include its slice too. When a coordinate of $R$ is reserved, keep
it fixed also in these slices. These slices are still connected.
All the pieces on one side of $e$ are now joined, and their union
has a limit point in the slice at $e$ by openness of the time map
on the neighbourhood. Indeed any relative neighbourhood of a point
in that slice meets the full slices at nearby division points.
Openness still holds with one unused coordinate fixed, since none
of the defining equations uses it. This proves connectedness.
Two points at the same time just require their allowed slice.

Retain the countably many sphere coordinates used for the pieces,
all marked division and endpoint times, and $e$ if applicable.
At any remaining marked time the check of continuity is confined
to the interior of one piece. This gives a second-countable
connection within the basic neighbourhood.

Finally a connected open $W$ admits a finite chain of these basic
neighbourhoods between the points. Choose one point in each
successive intersection. Select one interval coordinate of $R$
unrestricted throughout this finite chain and use a distinct
constant in it for each neighbourhood. Join the correspondingly
modified points in each neighbourhood by the preceding construction.
At each transition restore the connection by varying just this one
coordinate, and at the ends join back to the prescribed points.
These last segments have only finitely many times. Retain their
marked coordinates too. Away from those times the distinct constants
separate the finitely many constructions, so their embeddings together
still give an embedding in a countable product. This supplies the
claimed connected second-countable subspace of $W$.

## 6. Lessons from the tests

The binary choice on opposite children makes a path impossible
because it must pass the midpoint while two specified coordinates
are constrained at once. A connected subspace can cross using
attachments at other heights. The ternary choice obstructs even
second countability because a third attained label tests both
coordinate requirements at the same point.

Both constructions give an open monotone map with metrizable fibres.
Only the second has the weight bound of the OCA projection argument
when the continuum exceeds $\aleph_1$. Neither has countable spread.
In particular the countable union property and the eventual
singleton-fibre property used in the positive arguments cannot be
replaced just by information about the sizes of the individual fibres.

This note was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
