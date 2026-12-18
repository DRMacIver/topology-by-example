# Collective separation and the hyperspace of subcontinua

**Research note, 18 December 2026.** This continues the
[argument about separating fibres](locally-connected-separating-fibres.md).
The [open-colouring lemma](../lean/TopologyByExample/Theorems/OpenColouringFibres.lean)
and the [second-countable crossing criterion](volume-one/crossings/research.md)
have been verified in Lean. The latter has a direct proof under OCA
alone, including for open subspaces. The other deductions here are
informal. The general path question and the eleven Volume 1
classifications remain unchanged.

## Main findings

Let $X$ be a locally connected perfectly normal compact Hausdorff space.
For an open set $V\subseteq X$, write $\mathcal C(V)$ for the Vietoris
space of nonempty compact connected subsets of $V$, including singletons.
A basic open set prescribes an open set in which the continuum must lie
and finitely many open sets it must meet.

Assume OCA and $\mathsf{MA}_{\aleph_1}$ throughout. Both follow from
PFA. Section 4 records where these assumptions enter.

* **Uniform separation.** If two points cannot be joined in a connected
  open set, there are two fixed open sets in a fixed connected open
  neighbourhood whose images are separated, at every sufficiently
  late stage, by **one** overlap. For each stage a continuous function
  takes the full range $[0,1]$ on every fibre over the separator.
  The same function works back to a common starting stage. See §4.
* **The hyperspace test.** If $\mathcal C(V)$ has the countable chain
  condition (ccc), then $V$ is locally path connected. In fact a single
  metrizable quotient then suffices to remove all the locally separating
  overlaps in its image of $V$. Section 1 gives equivalent conditions
  for this simultaneous conclusion.
* **A weaker test for paths.** Local path connectedness of $V$ is
  equivalent to density of the metrizable members of $\mathcal C(V)$.
  A failure therefore has a fixed open witness. There are two open sets
  in a connected open neighbourhood such that *every* subcontinuum in
  the neighbourhood meeting both sets is nonmetrizable. Section 4 further
  rules out any connected second-countable subspace meeting both.
* **A special case.** A base of open sets with countable boundaries
  suffices for local path connectedness. More generally it suffices that
  there be no continuum-sized disjoint family of nondegenerate
  subcontinua.
* **The forcing obstruction.** The forcing of open sets of projected
  paths preserves $\omega_1$ exactly when the hyperspace in the given
  domain is ccc. In the absence of a path between the prescribed
  endpoints the whole forcing collapses $\omega_1$. The proof uses
  uncountable families of incompatible choices on arbitrarily short
  time intervals.

The difference between the two hyperspace tests matters. In the first
there is **one countable family** of continua witnessing every nonempty
open set of the hyperspace. In the second one only asks for **one
metrizable continuum per open set**, with no common countability bound.

## 1. One projection for all connected open sets

### Background and notation

Every closed subspace of $X$ is separable. Indeed it is compact,
first countable since points are $G_\delta$, and ccc by hereditary
Lindelöfness. Apply
[Todorčević's consequence of $\mathsf{MA}_{\aleph_1}$, Theorem 2.2](https://www.math.utoronto.ca/~stevo/Todorcevic_Structure5.pdf#page=3).
Consequently $X$ is hereditarily separable here. To see the latter
implication directly, if a subspace were nonseparable, recursively choose
a left-separated sequence of length $\omega_1$ and use first countability
to see that no countable subset of its closure is dense. Each point in
the closure is in the closure of a bounded initial segment.

The hyperspace $\mathcal C(X)$ is compact Hausdorff. In the compact
Vietoris hyperspace of nonempty closed sets, disconnectedness is open,
as witnessed by two disjoint open sets covering a set and both meeting
it. It is also first countable. At $K$ use a decreasing countable outer
base of $K$ in $X$, available since $K$ is a compact $G_\delta$, and
hit conditions from the local bases at a countable dense subset of $K$.
The open subspace $\mathcal C(V)$ is ccc iff it is separable. For the
forward direction, its closure is ccc and compact first countable, so
the same theorem applies, and the subspace is open in its closure.
The reverse direction is immediate.

Fix a countable dense $D\subseteq X$. Use an increasing sequence of
countable families of continuous real functions, taking unions at
limit stages. These give monotone quotient maps
$p_\alpha:X\to Y_\alpha$ onto their compact metrizable images, for
$\alpha<\omega_1$. As in [§1 of the preceding note](locally-connected-separating-fibres.md),
make each point of $D$ a singleton fibre and make $V$ saturated from the
beginning. Make every successor detect every nontrivial old fibre,
so that the diagonal map is an embedding. Here monotonicity means
connected fibres. All these projections and their bonding maps are
closed, so preimages of connected sets are connected. Each image is
locally connected and hence locally path connected by metrizability
and compactness. Any prescribed countable list of functions can be
included initially. We use the following consequences.

1. Each open or closed subset of $X$ is saturated from some stage on.
   It is a cozero or zero set, and a continuous real function on the
   compact embedded space depends on countably many coordinates.
2. Each metrizable compact subset $K$ consists of singleton fibres
   from some stage on. Saturate $K$ and include countably many coordinates
   separating its points, using second countability of $K^2$ off the
   diagonal.
3. Write $E_\alpha\subseteq Y_\alpha$ for the exceptional points and
   $S_\alpha=X\setminus p_\alpha^{-1}(E_\alpha)$. The $S_\alpha$
   increase, contain $D$, and are homeomorphic to their images by
   closedness. They are Polish by the OCA lemma, which expresses
   $E_\alpha$ as a countable union of overlaps
   $p_\alpha[A]\cap p_\alpha[B]$ for disjoint closed $A,B\subseteq X$.
   Such overlaps are nowhere dense since they miss $p_\alpha[D]$.

Write $p^\#W=Y\setminus p[X\setminus W]$ for the open set of points
whose whole fibre lies in $W$, when $p:X\to Y$ is such a projection
and $W$ is open. This can differ from the ordinary image of $W$. It contains
$p[D\cap W]$. By a local separator in an open space we mean a subset
whose removal disconnects some connected open subset of that space.

### The equivalence

The following conditions are equivalent.

1. $\mathcal C(V)$ is separable.
2. At some stage $p$, the set $p^\#W$ is connected for **every**
   connected open $W\subseteq V$.
3. At some stage $p$, for every pair of disjoint closed sets $A,B$ in
   $X$, the set $p^{-1}(p[A]\cap p[B])$ does not locally separate $V$.
4. At some stage the singleton locus intersects every nonempty connected
   open $W\subseteq V$ in a dense path connected subspace.

Whenever condition 1 holds, every sufficiently late stage works for
2–4. In particular $p^\#W$ is allowed to depend on $W$, while the
stage is common to all $W$.

**1 implies 2.** Choose a countable dense family $K_n$ and go to a
common stage saturating all its members. If $p^\#W$ had a separation,
its two sides would pull back to nonempty open subsets of $W$. There
is a continuum in $W$ meeting both. Indeed connected open subsets of
a locally connected compact Hausdorff space are continuumwise connected.
Cover by connected open sets with compact closures inside $W$, take a
finite overlapping chain between the points and unite the closures.
Thus some $K_n$ lies in $W$ and meets both sides. Its image lies
entirely inside $p^\#W$ by saturation, contrary to connectedness.

**2 implies 3.** Put $H=p[A]\cap p[B]$. Cover a connected open
$L\subseteq V$ by connected open sets $W_i\subseteq L$ each missing
at least one of $A,B$. The sets $p^{-1}(p^\#W_i)$ lie inside $W_i$,
miss $p^{-1}(H)$ and are connected by 2 and closed monotonicity.
When $W_i,W_j$ intersect, their intersection contains a member of $D$,
so the two smaller sets intersect as well. Their union is connected
because the open cover of $L$ has connected intersection graph. It
contains $D\cap L$, so is dense in $L$. This proves 3.

**3 implies 2.** Suppose $p^\#W$ has two sides and pick $a,b$ above
opposite sides. Write $W=\bigcup_n F_n$ with $F_n$ closed in $X$. Then

$$
W\setminus p^{-1}(p^\#W)
= W\cap\bigcup_n p^{-1}\big(p[F_n]\cap p[X\setminus W]\big).
$$

Starting with $W$, delete the first closed set on the right. The
remainder is connected open by 3 and contains $a,b$. Choose a connected
open neighbourhood of both with compact closure in that remainder,
using the finite chain argument above. Iterate inside this neighbourhood
with the next closed set, and so on. The intersection of the nested
compact connected closures is a continuum containing $a,b$ inside
$p^{-1}(p^\#W)$. Its image contradicts the separation.

Moreover 3 implies that $H$ itself does not locally separate $p[V]$.
A connected open set witnessing separation would pull back to a
connected open set witnessing it upstairs, since $V$ is saturated.

**3 implies 4.** The connected open $p^\#W$ lies in a locally path
connected compact metric space. Between two singleton endpoints there,
use the countable closed overlap cover of $E$ and Baire category in
the fixed-endpoint path space. Missing each overlap is dense open.
For density subdivide a path into small connected open sets, perturb the
vertices off the overlap, then join in the complements, which are
connected open by 3. The resulting path avoiding $E$ lifts into $W$
by the continuous inverse on singleton fibres. Density follows from $D$.

**4 implies 1.** A nonempty basic open family in $\mathcal C(V)$ has
a member lying in one connected component of the prescribed containing
open set. That component is open and meets all the prescribed hit sets.
By 4 a finite concatenation of paths in its singleton locus meets them
all. Thus $\mathcal C(S\cap V)$ is dense in $\mathcal C(V)$, where
$S$ is the singleton locus at this stage. Its Vietoris topology agrees
with the subspace topology and is second countable since $S$ is second
countable. This yields 1.

To get actual paths throughout $V$, prescribe any two points of $W$ as
singleton fibres by taking a later stage. The entire proof from 1 works
there too. The argument also explains why the projected overlap test
alone at an individual stage does not settle every local question.
A lift must stay in the particular open set requested upstairs.

## 2. A fixed pair of open sets

The following are equivalent for an open $V\subseteq X$.

1. $V$ is locally path connected.
2. The metrizable members of $\mathcal C(V)$ are dense.
3. For each connected open $W\subseteq V$ and each pair of nonempty
   open sets $A,B\subseteq W$, there is a **metrizable** continuum
   $K\subseteq W$ meeting both.

**1 implies 2.** As in the last step of §1, work in the component
of the containing open set that meets all the hit sets. Join a finite
list of points there by a path. A compact Hausdorff image of the unit
interval is metrizable.

**2 implies 3.** Without the metrizability requirement there is a
continuum by the finite chain argument. Thus the indicated open family
in the hyperspace is nonempty.

**3 implies 1.** Fix a connected open $U\subseteq V$ and $s,t\in U$.
Start sufficiently late that $U$ is saturated and $s,t$ have singleton
fibres. We will arrange that the singleton locus at a countable limit
stage can connect open sets in the image of $U$.

At stage $\alpha_0$ take a countable base of connected open sets for
$p_{\alpha_0}[U]$. At step $n$, enlarge the chosen countable base at
$\alpha_n$ to include the pullbacks of all earlier chosen base elements.
These are connected by closed monotonicity of the bonding maps. For
each triple of members $T,A,B$ of this base with $A,B$ nonempty and
contained in $T$, apply 3 to their preimages in $X$. Choose a metrizable
continuum for the triple. Take $\alpha_{n+1}>\alpha_n$ sufficiently
large that every point of every chosen continuum has singleton fibre,
using §1. Take a countable connected open base at the new stage and
continue.

Let $\delta=\sup_n\alpha_n$ and $p=p_\delta$. The earlier bases pulled
up to $\delta$ form a base of connected open sets for $p[U]$. In any
such basic $T$, **every two nonempty open subsets of $T$ can be met
by a continuum in $T\setminus E_\delta$**. Indeed choose a basic
subset of each and pass to a common finite step including all three
basic sets. Containments already hold there by surjectivity. Project
the chosen continuum from $X$ to $Y_\delta$.

It follows that $T\setminus E_\delta$ is connected. A separation in
the subspace topology would give two open sets violating the preceding
conclusion. These connected traces glue over any connected open
$L\subseteq p[U]$ because every nonempty intersection of base elements
meets $p[D]$. Hence $L\setminus E_\delta$ is connected and dense in $L$.
In particular no closed overlap in the countable cover of $E_\delta$
locally separates $p[U]$. The path approximation and Baire argument
of §1 now gives a path in $U$ from $s$ to $t$. Thus every connected
open subset of $V$ is path connected.

### What a failure would force

In particular a failure of local path connectedness gives a **fixed**
connected open $W$ and disjoint nonempty open $A,B\subseteq W$ such
that no metrizable continuum in $W$ meets both. They may be shrunk to
have disjoint closures in $W$. Retain this same triple at every stage
after it becomes saturated. Write $R_\beta=X\setminus S_\beta$.

Fix a stage $\alpha$ this late and a continuum $L\subseteq p_\alpha[W]$
meeting $p_\alpha[A]$ and $p_\alpha[B]$. Even an arc can be used.
Then $p_\alpha^{-1}(L)$ is a nonmetrizable continuum. For **each**
$\beta\geq\alpha$,

$$
L\cap p_\alpha[R_\beta]
$$

either contains a point with nonmetrizable $p_\alpha$-fibre or is
uncountable. Indeed, if this intersection were countable and all its
points had metrizable fibres, take a common later stage making every
point of those fibres singleton. All other points over $L$ were
already singleton at $\beta$. The resulting stage would embed
$p_\alpha^{-1}(L)$ into a metrizable space.

In particular, if the fibres of $p_\alpha$ over $L$ are metrizable,
each of these intersections contains a Cantor set, since $R_\beta$
is a countable union of compact sets. One of the closed overlaps at
$\beta$ already accounts for such a Cantor set after projection to
$\alpha$. Yet the intersections decrease to the empty set, since each
individual fibre over $L$ eventually consists of singleton points.
The argument does not assert that the same Cantor set works at all stages.

### Two sufficient size bounds

If there is no family of $2^{\aleph_0}$ pairwise disjoint nondegenerate
subcontinua in $X$, each $E_\alpha$ is countable. Otherwise one of its
compact pieces contains a Cantor set and the corresponding fibres give
such a family. Now use the [individual cut argument, §§2–3](locally-connected-separating-fibres.md)
to get local path connectedness. The countable limit stage from that
argument matters, since a single exceptional point can separate at
an arbitrary stage.

A base of open sets with countable boundaries also suffices. For
disjoint closed patches $A,B$, cover $A$ by finitely many such basic
sets whose closures miss $B$. Each connected fibre meeting both must
meet the boundary of one of those basic sets. Hence their overlap in
the image is countable. Apply the countable cover of $E_\alpha$ and
the same argument. Equivalently one can apply the first size bound
directly using a base of size at most $\aleph_1$ with countable
boundaries. Such a base is obtained by refining each member of an
ordinary base of that size by countably many of the given basic sets.
Every nondegenerate continuum meets one of their boundaries, and
$\mathsf{MA}_{\aleph_1}$ implies $2^{\aleph_0}>\aleph_1$.

## 3. What happens to the proposed path forcing

Fix a connected open $U$ and singleton endpoints $s,t$ as before.
Take $U$ saturated throughout. Write $P_\alpha$ for the Polish space
of paths in $p_\alpha[U]$ between their images, with the uniform
topology. Let $r^\beta_\alpha:P_\beta\to P_\alpha$ be postcomposition
with the bonding map. These maps have dense range by the [subdivision
argument in §4](locally-connected-separating-fibres.md).

### Which paths can be lifted even once?

At every stage $\alpha$, the paths in $P_\alpha$ which hit $E_\alpha$
and lift to $P_{\alpha+1}$ form a meagre set.

Write $q:Y_{\alpha+1}\to Y_\alpha$ for the bonding map. The construction
detects every nontrivial fibre at the successor, so $E_\alpha$ is exactly
the set of points with nontrivial $q$-fibre. Take a countable cover by
overlaps $H=q[A]\cap q[B]$ of disjoint closed patches in $Y_{\alpha+1}$,
using a countable base with small closures. For each such pair take
two closed sets $F_0,F_1$ whose interiors cover $Y_{\alpha+1}$, with
$F_0$ missing $A$ and $F_1$ missing $B$. Use complements of disjoint
open neighbourhoods with disjoint closures.

Every path upstairs admits a finite rational subdivision with each
closed time piece mapping inside one of the two $F_i$. For each fixed
subdivision and assignment consider the paths downstairs which hit
$H$ and map each piece into the corresponding $q[F_i]$. This set is
closed and has empty interior.

Indeed a hit occurs at an interior time since the endpoints are
singleton. On a closed piece containing that time the assigned $F_i$
omits a point of the fibre over the hit. There are points outside
$q[F_i]$ arbitrarily close to the hit. Approximate the omitted point
outside $F_i$ by points of $p_{\alpha+1}[D]$, which have singleton
$q$-fibres. In a small path connected neighbourhood of the hit,
reroute a short interval to visit such a point at the hit time,
keeping the ends of the interval fixed. This works even at subdivision
vertices and gives arbitrarily small perturbations violating the
closed requirement. Countably many choices prove the assertion.

Thus if $s,t$ cannot be joined in $U$, at **every** successor the
range is dense and meagre. Any path missing $E_\alpha$ would already
lift to $X$. In fact at a fixed stage, if the range is nonmeagre,
the paths missing $E_\alpha$ are nonmeagre and include a path lifting
all the way.

### Collapse of the first uncountable ordinal

Use the poset from the preceding note. Its conditions are pairs
$(\alpha,O)$ with $O$ a nonempty basic open set in $P_\alpha$.
A condition $(\beta,O')$ strengthens it when $\beta\geq\alpha$ and
$r^\beta_\alpha[O']\subseteq O$.

**Claim.** If $s,t$ cannot be joined in $U$, this poset collapses
$\omega_1$. In particular it cannot be proper. The category computation
alone would not give this conclusion.

Let $G$ be the union of the open $V\subseteq U$ for which
$\mathcal C(V)$ is ccc. By §1, $G$ is locally path connected.
We only need that $s,t$ do not belong to a single component of $G$.
The set $U\setminus G$ has a countable dense subset. At its points
take countable local bases of connected open sets inside $U$, and
enumerate their union as $(V_j)_{j\in\mathbb N}$. Every open subset
of $U$ meeting $U\setminus G$ contains some $V_j$. For each $j$,
$\mathcal C(V_j)$ fails ccc. Choose pairwise disjoint nonempty basic
open families

$$
\mathscr H_{j,\xi}\subseteq\mathcal C(V_j)
\qquad(\xi<\omega_1).
$$

For each $(j,\xi)$ take a stage $\lambda(j,\xi)$ saturating $V_j$,
the containing open set of the family and all of its hit sets.
Take the latter opens inside $V_j$.

For a nondegenerate closed interval $I\subset(0,1)$ with rational
endpoints, a condition $(\alpha,O)$ **records** $\xi$ at $(j,I)$
if $\alpha\geq\lambda(j,\xi)$ and

$$
p_\alpha^{-1}(\gamma[I])\in\mathscr H_{j,\xi}
\qquad\text{for every }\gamma\in O.
$$

These preimages are continua by closed monotonicity. The membership
test is open on paths by saturation and compactness of $I$. It persists
under strengthening, because staying in or hitting a saturated open set
over $I$ can be read off at the original stage. Consequently compatible
conditions cannot record different ordinals at the same $(j,I)$.

**For each fixed $\xi$, it is dense to record $\xi$ somewhere.** Given
$(\alpha,O)$, choose a path in $O$ and subdivide time into finitely
many nondegenerate closed pieces. On successive pieces choose small
connected open sets in $p_\alpha[U]$ containing the corresponding
subpaths, so small that any path following them belongs to $O$.
Their preimages $W_i$ in $X$ are a connected open chain from $s$ to
$t$. Some $W_i$ meets $U\setminus G$, since otherwise the chain would
put the endpoints in one connected open subset of the locally path
connected $G$.

Choose $V_j\subseteq W_i$ and a rational interval $I$ strictly inside
that time piece. Go to $\beta\geq\alpha,\lambda(j,\xi)$. Project a
witness from $\mathscr H_{j,\xi}$ to $Y_\beta$. It lies in one open
component of the image of the containing open set and meets the
images of all the hit sets. Inside that component, run a path over $I$
visiting those hits. This is possible because the component is open
in a locally path connected space. The path stays inside $p_\beta[W_i]$.
Lift the original subdivision vertices to $Y_\beta$ and join them
inside the corresponding connected open sets $p_\beta[W_k]$, inserting
the prescribed segment over $I$ and joining to its ends in
$p_\beta[W_i]$. The resulting path projects into $O$ and passes the
recording test. Both requirements are open, so take a basic neighbourhood
witnessing the desired strengthening.

A generic filter now gives a partial function from the countable set
of pairs $(j,I)$ onto the ground-model $\omega_1$. This proves the
claim. In this argument the forcing allows a visit to **any** chosen
small neighbourhood inside a time piece, even if no eventual path
would need to make that visit. A forcing that restricts those visits
would need its own density argument.

### Exact scope of the collapse

In fact $\mathcal C(G)$ is ccc. Take a countable subcover of $G$ by
the open sets in its definition. At one common late stage, §1 gives
a singleton locus $S$ meeting every connected open subset of any
member of this cover in a dense path connected set. Cover any connected
open subset of $G$ by such smaller connected open sets. The traces on
$S$ glue to a path connected set since all nonempty open intersections
meet $D$. Apply §1 again.

Suppose first that $s,t$ lie in one component of $G$. At a late stage
as above, saturate $G$ as well, and take a basic condition requiring
paths to stay in its image. Such a condition exists by projecting a
path in $G$. Below this condition the forcing is $\sigma$-centred,
meaning a countable union of families each of whose finite subfamilies
have a common strengthening.

To see this, the paths in $S\cap G$ with these endpoints have a
countable dense family in the compact-open topology, by second
countability and metrizability of $S$. At any later stage these paths
project densely among paths staying in the image of $G$. Indeed, take
small connected open sets for a subdivision as above, staying inside
that image. Their preimages in $G$ have path connected traces on
$S$, and one can use points of $D$ at the intermediate vertices.
Thus every condition below the chosen one is witnessed by a path
from this countable family. Conditions witnessed by the same path
are centred, by passing to the latest of any finitely many stages
and taking a basic neighbourhood of its projection.

This proves a dichotomy for the endpoints. Either the entire poset
collapses $\omega_1$ or it has a $\sigma$-centred cone, according as
there is no path or there is a path between them in $G$.

For the **whole** poset the following are equivalent.

1. $\mathcal C(U)$ is ccc.
2. The poset is $\sigma$-centred.
3. The poset preserves $\omega_1$.
4. For all sufficiently late $\alpha$ and every $\beta\geq\alpha$,
   $r^\beta_\alpha$ is category-preserving, meaning the image of
   every nonempty open set is somewhere dense.

If 1 holds then $G=U$ and the preceding countable family works
everywhere. Earlier conditions can be strengthened to the chosen
stage by dense range. This proves 2, which implies 3 by ccc.

If 1 fails, some nonempty connected open $W\subseteq U$ has
$W\cap G$ empty or disconnected. Otherwise $G$ would be dense in
$U$, and the same $S$ used for $G$ would meet each such $W$ in a
dense path connected set after restriction to $G$. More precisely,
$S\cap G\cap W$ would have this property, so the argument for
4 implies 1 in §1, using the second-countable $S\cap G$, would give 1.

In the empty case require a projected path to spend a nondegenerate
closed time interval in the image of $W$. In the disconnected case
also prescribe its values at the two ends of that interval to lie in
the images of two different components of $W\cap G$. The components
are open. Take the stage late enough to saturate all sets used.
These requirements admit a basic condition since the images of
$U,W$ are open and path connected. Below this condition subdivide
the prescribed interval using sets inside the image of $W$, retaining
the end requirements. Some member of the lifted chain must meet
$U\setminus G$. The recording argument applies verbatim on this
interval. Hence this condition forces a collapse, contradicting 3.

In particular properness of the whole poset would already give
the countable chain condition here.

To check 1 implies 4, take $\alpha$ as in §1. Inside a nonempty
open family at $\beta$ take a subdivision with small connected open
sets and pull these back to $W_i$ in $U$ as before. At $\alpha$
require the corresponding pieces to stay in $p_\alpha^\# W_i$.
This is a nonempty open requirement since these sets are connected
open, adjacent ones meet by $D$, and the endpoints have singleton
fibres. Paths satisfying it and missing $E_\alpha$ are dense there
by §1. Each lifts into the chosen family at $\beta$. Conversely,
4 gives ccc of the poset by the [maximal antichain argument in
§4 of the preceding note](locally-connected-separating-fibres.md),
so it implies 3. That argument even allows stationarily many limit
stages in place of all sufficiently late stages.

## 4. A single overlap separating the same open sets at every stage

There is a stronger uniform conclusion than the existence of some
local separator in each quotient. The open sets and the place where
the separation occurs can all be fixed. The patches producing the
overlap must vary.

Suppose $s,t$ cannot be joined in the connected open $U$ of §3. Then
there are a connected open $W\subseteq U$, disjoint nonempty open
$A,B\subseteq W$, a stage $\eta$ saturating all three sets, and
continuous $f_\xi:X\to[0,1]$ for $\eta\leq\xi<\omega_1$ with the
following properties.

* Each $f_\xi$ vanishes on $A\cup B$.
* For **every** $\eta\leq\alpha\leq\xi$, the closed set
  $$
  H^\xi_\alpha =
  p_\alpha[f_\xi^{-1}(0)]\cap p_\alpha[f_\xi^{-1}(1)]
  = \{y:f_\xi[p_\alpha^{-1}(y)]=[0,1]\}
  $$
  separates $p_\alpha[A]$ from $p_\alpha[B]$ in $p_\alpha[W]$.
  The equality uses connectedness of fibres.
* For every continuum $K\subseteq W$ meeting $A,B$, **all sufficiently
  late** $f_\xi$ map $K$ onto $[0,1]$. In fact for all sufficiently late
  $\alpha$ and every $\xi\geq\alpha$, some whole $p_\alpha$-fibre in
  $K$ witnesses the full range of $f_\xi$.

### Proof

At each stage choose a countable connected open base in the image of
$U$. At each nonzero limit $\delta<\omega_1$, all paths between the
marked points hit $E_\delta$. By the Baire argument there is one overlap

$$
H=p_\delta[C]\cap p_\delta[F]
$$

of disjoint closed patches in $X$ which locally separates $p_\delta[U]$.
Indeed $C,F$ may be taken from the pairs separated at the next stage.
The pullbacks of earlier base elements form a connected open base
at $\delta$. Some such basic open set $T$ is disconnected by $H$.
Otherwise, in a connected open set witnessing local separation, the
basic sets contained in it would remain connected after deleting $H$
and still meet on all their original nonempty intersections by density
of $p_\delta[D]$. Their union after deletion would be connected.

Pick two earlier basic open sets inside $T$ lying on different sides
of $H$, shrinking them so that their closures are disjoint and miss
$H$. The three basic sets come from stages strictly below $\delta$.
The maximum of their three stages is regressive on the club of nonzero
countable limits. By pressing down, on a stationary subset this maximum
is constant. There are just countably many triples up to that stage,
so one triple recurs on an unbounded set of limits. Pull it back to
$X$, obtaining $W,A,B$ and take $\eta$ to be that maximum. This choice
can also be made without invoking pressing down by name. If every
triple occurred only boundedly often, close a countable limit under
the bounds for all triples at earlier stages. No triple could then
serve at that limit.

At each of these recurrent limits $\delta$, take a continuous function
separating $C$ from $F$ by the values zero and one. Multiply it by a
continuous cutoff pulled back from $Y_\delta$, equal to one on $H$
and zero on the closures of the two small basic sets. The product
$g_\delta$ vanishes on $A\cup B$ and takes the full range on every
fibre over $H$. It may be taken to factor through $p_{\delta+1}$,
since the two patches have disjoint compact images there.

For each $\xi\geq\eta$ take a recurrent $\delta\geq\xi$ and put
$f_\xi=g_\delta$. Every fibre over $H$ at $\delta$ is contained in
a fibre over $H^\xi_\alpha$ at each $\eta\leq\alpha\leq\xi$.
The latter closed set misses the two prescribed open sets by saturation.
If a connected subset of its complement inside $p_\alpha[W]$ met both,
its full preimage in $X$ would be connected, would meet $A,B$, and
would project at $\delta$ to a connected set in $T$ missing $H$ and
meeting both sides. This is impossible. Finally take $\alpha$ late
enough to saturate $K$ and apply the separation to $p_\alpha[K]$.
This proves all three properties.

### Consequences and limits of the argument

At a limit $\delta$ from the [club with no exceptional local cut
points](locally-connected-separating-fibres.md), the separator
$H^\xi_\delta$ inside $p_\delta[W]$ must be uncountable for every
$\xi\geq\delta$ once $\delta\geq\eta$. Otherwise one could join a
point on each side by the countable avoidance argument. The set
contains a Cantor set since it is relatively closed in an open
metrizable subspace of a compact metric space.

At each recurrent $\delta$ the very next stage removes the entire
overlap of the zero and one sets of $g_\delta$. At the next recurrent
limit the same three open sets require a replacement. In particular
this is stronger than a succession of unrelated local obstructions
in smaller and smaller parts of $X$.

For the fixed $W,A,B$, the closed sets
$p_\xi^{-1}(H^\xi_\xi)$ separate $A$ from $B$ in $W$, and every
second-countable subspace of $X$ eventually misses them. For the latter
assertion take a countable relative base of the subspace, saturate its
ambient open representatives and its closure at a single stage, and use
regularity. A second point in the fibre of a subspace point would
belong to the closure of each relative basic neighbourhood of that
point, which is impossible. Thus even a connected second-countable
subspace meeting $A,B$ inside $W$ is ruled out.

This gives another formulation of §2. It suffices, in each connected
open set, to meet each pair of nonempty open sets by a **connected
second-countable subspace**, with no compactness or path assumption.
Conversely local path connectedness gives compact metrizable path
images doing this.

### Which assumptions are used?

With separability of $X$ given, OCA alone suffices for the equivalence
in §1 stated with *separability* of the hyperspace, the path test in
§2 and the uniform separation in §4. Martin's axiom supplied separability
and allowed us to turn failure of separability of the hyperspace into
an uncountable disjoint family for §3.

There is also a version of the path test and uniform separation under
$\mathsf{MA}_{\aleph_1}$ alone if $w(X)\leq\aleph_1$ is assumed.
Enumerate a separating family of at most $\aleph_1$ continuous functions
along the stages, making the projections monotone as before. The
diagonal is an embedding by construction. Now $E_\alpha$ is a union
of at most $\aleph_1$ closed overlaps, by taking pairs of basic open
sets in $X$ with disjoint closures. In the path arguments one can meet
$\aleph_1$ dense open requirements in a nonempty Polish space by
Martin's axiom. Use basic open sets ordered by inclusion, refining
closures inside each requested open set and driving diameters to zero
in a complete metric. This gives the same path test and the same
pressing-down argument. The singleton loci need only be second countable
for these proofs. The change in §4 is that the patches at $\delta$
may first be separated at some later countable stage, with no guarantee
that $\delta+1$ suffices.

### Remaining question

A remaining problem is to exclude the family $H^\xi_\alpha$ for
a fixed triple. Mere eventual disappearance of each individual
overlap does not suffice. For example, in a square the vertical
segments at distinct interior abscissae between two fixed vertical
strips are closed separators, and each point is on at most one.
The extra information here is that the separators come from full
oscillation on connected fibres at every earlier stage, and eventually
miss each entire second-countable subspace. I do not have a proof
that these requirements conflict with OCA and $\mathsf{MA}_{\aleph_1}$.

This note was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
