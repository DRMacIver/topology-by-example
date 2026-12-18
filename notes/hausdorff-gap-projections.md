# A Hausdorff gap realised by connected fibres

**Research note, 18 December 2026.** This is an informal ZFC test
of the [iterated height construction](compact-lifts-and-crossings.md)
and of the [Cantor retraction obstruction](second-countable-crossings.md).
It realises the decreasing exceptional sets in
[the gap calculation](compact-locally-connected-frontier.md) as actual
exceptional sets of a continuous tower of monotone projections.

The space is compact Hausdorff, first countable, separable and locally
path connected, of weight $\aleph_1$. The projection fibres are all
metrizable. The singleton loci are increasing dense Polish subspaces
covering the space. No single locus contains a connected crossing.
A fixed Cantor set is a retract of every locus. Moreover the rectangles
of [§7 of the height argument](compact-lifts-and-crossings.md) recur
to arbitrary finite depth at arbitrarily late stages.

Yet there is a single arc through the Cantor set. The space has an
uncountable discrete subspace. In particular it lacks perfect normality,
and the singleton loci fail to contain even this one compact metrizable
arc at any stage.

## 1. The time sets

In $I=[0,1]$ take disjoint Cantor sets $H,C_0,C_1,\ldots$ with some
$C_j$ in each nonempty open interval. Take $H$ first and choose the
others successively inside rational intervals off the finitely many
previous choices. Put $T_0=\bigcup_j C_j$. On each $C_j$, identified
with $2^{\mathbb N}$, take a copy of the same decreasing family
$$
 G_\alpha=\{a:A_\alpha\subseteq^* a\subseteq^* B_\alpha\},
 \qquad 0<\alpha<\omega_1,
$$
from a [Hausdorff gap, as in Smythe, Theorem 2.1 and the following
discussion](https://pi.math.cornell.edu/~ismythe/Set_theory_projections.pdf#page=8).
Here the $A_\alpha$ increase modulo finite sets, the $B_\alpha$
decrease modulo finite sets and there is no common interpolant.
Each $G_\alpha$ is $F_\sigma$ by taking literal inclusions past a
finite threshold. In every cylinder it contains a Cantor set. Indeed
$B_\alpha\setminus A_\alpha$ is infinite, since otherwise the common
class modulo finite sets would interpolate the gap. Bits on that
difference beyond the threshold and the cylinder may be chosen freely.

Let $T_\alpha$ be the union of these copies over $j$. Thus
$T_\alpha$ decreases to the empty set, is dense in $I$ and is a
countable union of compact nowhere dense sets $F_{\alpha n}$. For
$\alpha=0$ take $F_{0n}=C_n$. Omit any empty pieces. Every fixed time
belongs to only countably many of the pieces across all stages, since
it eventually leaves $T_\alpha$.

## 2. Free coordinates over closed sets

Use coordinates
$$
 (t,r,u,z)\in I\times I\times I^{\mathbb N}\times I^{\mathcal J},
 \qquad \mathcal J=\{(\alpha,n):F_{\alpha n}\ne\varnothing\}.
$$
Write $F_a$ for the closed time set of a label $a\in\mathcal J$.
Choose pairwise almost disjoint infinite subsets of $\mathbb N$
indexed by the labels, for instance the sets of finite prefixes of
distinct infinite binary sequences under a fixed coding. Enumerate
the subset for $a$ increasingly as $d(a,0),d(a,1),\ldots$.

For $t\notin F_a$ let $h_a(t,u)$ be the following continuous function
of $u$ and the distance $\rho$ from $t$ to $F_a$. At $\rho=2^{-m}$
use $u_{d(a,m)}$. Interpolate affinely in $\rho$ between consecutive
such prescriptions. Define $X$ by imposing
$$
 z_a=h_a(t,u)\quad(t\notin F_a)
$$
for every $a$. Thus $z_a$ is entirely free over $F_a$. Each violation
is open, so $X$ is compact Hausdorff. The time fibre is a product of
intervals on $r,u$ and the countably many free coordinates. All
remaining coordinates are continuous functions of these at fixed
time. In particular the fibre is compact metrizable and path connected.
The time map is closed and monotone, giving connectedness. At each
point the projection retaining $t,r,u$ and all coordinates free
there has singleton fibre, proving first countability by closedness.

### Local path connectedness

At a point of time $t_0$, absorb any finitely many restrictions on
coordinates which are determined there into smaller restrictions on
$t,u$ by continuity. Retain open interval restrictions on a finite
set $A$ of free coordinates as well as a product box on $t,r,u$.
Shrink the time interval so that whenever a coordinate in $A$ is
determined, the indices it uses are in tails of the corresponding
almost disjoint sets which are pairwise disjoint and miss the finitely
many restricted indices of $u$. This works because $t_0\in F_a$ for
each $a\in A$.

This neighbourhood admits a continuous section over its whole time
interval. For each $a\in A$ choose a constant inside its restriction
and set the whole corresponding tail of $u$ equal to that constant.
Use allowed fixed values at the finitely many restricted indices
and zero elsewhere. Keep $r$ fixed inside its interval. Set $z_a$ to
the chosen constant for $a\in A$. At all other labels use the formula
where determined and zero where free. For each such other label its
indices meet the specified tails in only finitely many places. Thus
its formula is zero sufficiently near its own closed time set wherever
determined, giving continuity there.

The allowed slice at each time is convex in the product coordinates,
since all the defining equations at that time are linear and the
restrictions are intervals. Join any point of the slice to the section
by a line segment. This proves local path connectedness and also
openness of the time map. Countably many countable dense sets in
fibres over a countable dense set of times outside $T_0$ now have
dense union, proving separability.

## 3. The tower

Let $p_\alpha$ retain $t,r,u$ and just the $z_{\xi n}$ with $\xi<\alpha$.
The images $Y_\alpha$ are compact metric and locally connected. The
projections form a continuous tower at limit ordinals, and all the
coordinates are eventually retained. The fibre at any point consists
of independent interval choices on the remaining free coordinates.
It is nontrivial **exactly** at the times in $T_\alpha$, since these
sets decrease and all stage $\alpha$ labels are still available.
Every nontrivial fibre is detected by the next stage.

* The exceptional centres are covered by the countably many overlaps
  of the images of $z_{\alpha n}=0$ and $z_{\alpha n}=1$. Such an
  overlap consists of all centres over $F_{\alpha n}$. The singleton
  locus $S_\alpha$ in $X$ is dense by openness of the time map. It is
  homeomorphic to the complement of the exceptional set in the metric
  image, so is Polish.
* No exceptional point locally separates $Y_\alpha$. Indeed $r$ is a
  separate interval factor and the remaining factor is locally path
  connected with no isolated points. The section argument above works
  verbatim in the retained coordinates. In a small product neighbourhood
  paths can avoid a specified point by moving to a different $r$ level,
  first moving in the other factor if necessary. A base of connected
  neighbourhoods remaining connected after puncture rules out a local
  separation, since each open complementary component would accumulate
  at the puncture.
* Each $S_\alpha$ omits a dense set of times and therefore has no
  connected subspace meeting two times. Take the copy of $H$ with
  $r,u,z$ zero. Each $S_\alpha$ contains it and separates any two
  of its points by a clopen time cut, giving a retraction by
  [the clopen extension argument](second-countable-crossings.md).
  These retractions cannot agree on all overlaps. In fact if they
  agreed they would define a continuous retraction on $X$. Every
  convergent sequence together with its limit is contained in some
  $S_\alpha$ by countability, and $X$ is first countable. This would
  contradict connectedness.

### The height rectangles

In $Y_0$ fix the arc with $r,u$ zero and let $P$ be its part over
$C_0$. The overlap at label $(0,0)$ covers $P$. For any finite
subsequence $0=\alpha_0<\cdots<\alpha_n$ run the recursion of
[§6 of the height argument](compact-lifts-and-crossings.md), using
the coordinate heights, or any separating heights factoring through
the respective next stages. At step zero use the indicated overlap.

For every $t\in C_0\cap T_{\alpha_n}$ **all** centres above $t$ at
the last stage are exceptional. Working backwards, all centres over
$t$ at each intermediate stage belong to the corresponding $B_i$,
since each has some overlap and the separating height takes every
value on the fibre. In any nonempty relatively open part of $P$
there is a Cantor set of these times. Shrink it to a Cantor subset
inside a single $F_{\alpha_1 m}$ by Baire. All the first-stage
centres over these times form a compact subset of $B_1$ in a single
overlap. The rectangle in §7 there now has the full interval of
heights. The same argument works with a further terminal stage by
using the time set of that later stage.

### What breaks

Take the arc $t\mapsto(t,0,0,0)$ upstairs. It meets every time fibre
and remains outside the scope of any one singleton locus. Its image
is closed but never saturated for $p_\alpha$. There is also a direct
discrete subspace. For each label $a$ choose a time in $F_a$ and
set every other coordinate to zero except $z_a=1$. These points
are isolated from one another by their own coordinates. This proves
the weight lower bound $\aleph_1$, with the upper bound supplied by
the product, and violates hereditary Lindelöfness.

In the perfectly normal problem every closed set eventually becomes
saturated and every second-countable subspace eventually lies in a
singleton locus. The example shows why these requirements matter even
when all the indicated projection and retraction tests can be imposed
simultaneously.

This note was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
