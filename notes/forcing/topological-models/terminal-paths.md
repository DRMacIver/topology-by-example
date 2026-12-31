# Terminal paths and sequential compacta

The [model](../../../lean/TopologyByExample/Forcing/CompactChains/Result.lean)
satisfies GCH and separates $A$ from $N$. A [second construction](higher-paths.md)
retains the separation at large bounding number, with $K$ as well.

* Every countably tight compact Hausdorff space is sequential.
* Some perfectly normal, countably compact Hausdorff space is noncompact.

There is a difficulty in arranging this combination. In a first-countable
countably compact space, every sequence has a convergent subsequence.
Such a space is sequentially closed in **every** Hausdorff compactification.
A countably tight compactification would therefore contradict $A$. We will
construct a compactification $K$ in which the terminal paths form a dense
subspace $X$. At every omitted point $p$ we can approach $p$ from $X$
using a countable set. The uncountable tightness comes from the remainder
$R=K\setminus X$ itself. A supply of continuous maps of ordinal intervals
into $R$ also allows us to preserve the properties of $X$ while forcing $A$.

## The paths and the splittings

Work first with $\diamondsuit$. A [path](../../../lean/TopologyByExample/Forcing/Tracked/Paths.lean)
is a partial map on $\omega_1$ with marks in $\{1,2,\ldots,\omega\}$.
Before each mark there must be only finitely many marks, all finite.
A path with finitely many marks, none equal to $\omega$, is live. These
are the points of $R$, including the empty path. Every other path is
terminal. This covers both a last mark $\omega$ and infinitely many
successive finite marks. Every path has countable bounded domain.

At height $\alpha$ project to the restriction below $\alpha$. A terminal
projection determines the whole path. Each live projection $s$ has countably
many options for the next coordinate. Zero leaves the path unchanged, a
positive integer adds a mark and $\omega$ ends the path. Write $s[c,i]$
for $s$ extended by the mark $i$ at $c$ whenever $\operatorname{dom}s
\subseteq c$.

For each live $s$ at $\alpha$ add clopen tests for the values $n<\omega$
of a coordinate. Above $s$ the value is the actual option taken at
$\alpha$. Off $s$ assign a natural number locally constantly in the
earlier projection. This last choice is the main part of the construction.
The option $\omega$ passes none of the tests for $s$. In particular, any
neighbourhood of it allows all but finitely many options over the same
prefix, as long as one looks just at the new coordinate.

Let $\mathcal B_\alpha$ consist of finite intersections of tests at heights
below $\alpha$ and their complements. It is countable for
$\alpha<\omega_1$. Agreement in these tests is precisely agreement of
the projections, by considering the first disagreement. At a terminal
projection, $\mathcal B_\alpha$ already gives a local base in the final
space, since every later test is locally decided by earlier ones. In
particular $K$ is Hausdorff and first countable at the points of $X$.

The [compactness proof](../../../lean/TopologyByExample/Forcing/Tracked/PathCompact.lean)
works for any such choices. Follow an ultrafilter on $K$ through the
projections. At a live prefix use the unique finite option whose test is
in the ultrafilter, if there is one, and use $\omega$ otherwise. Continue
a terminal prefix unchanged and take unions at limits. At each step
the tests for the other prefixes are locally decided at our path by
earlier tests. Inductively the ultrafilter contains every basic
neighbourhood of the resulting path.

Every [compact subspace of $R$ is scattered](../../../lean/TopologyByExample/Forcing/Tracked/Scattered.lean).
Indeed, if a nonempty compact $G\subseteq R$ has no isolated points,
take a countable limit $\delta$ such that each member of
$\mathcal B_\delta$ meeting $G$ contains two points of $G$ distinguished
before $\delta$. To do this, close under the bounds obtained by making
these choices at earlier heights. The projection of $G$ is now a
nonempty countable compact Hausdorff space without isolated points,
which is impossible.

## Two requirements on the choice of colours

For $p\in R$ and $i$ a positive integer, require
$c\mapsto p[c,i]$ to be continuous on the tail of $\omega_1$ on which it
is defined. At a split of $s$ at height $\alpha$ this gives two
[prescriptions](../../../lean/TopologyByExample/Forcing/Tracked/Lines.lean)
near $s$ in the punctured projection.

1. Give $s[c,i]$, $c<\alpha$, the colour $i$ sufficiently near $s$.
2. If $s=p[d,j]$ for $d<\alpha$, give $p[c,j]$, $c<d$, the colour zero
   sufficiently near $s$.

Only defined extensions are considered. To check continuity at $d$,
consider the new test at height $\alpha$. If $d>\alpha$, the paths
eventually agree through $\alpha$. Otherwise at the projection being
split the required value is $i$ when $d=\alpha$ and zero when
$d<\alpha$. At all other projections local constancy suffices. This
proves continuity by induction. In particular, at the time of choosing
the colours the prescribed sets are relatively closed off $s$, by
compactness of the corresponding closed ordinal intervals in the
earlier projection. They are pairwise disjoint there and consist of
live projections.

For the second requirement code the terminal paths by ordinals below
$\omega_1$, using CH. Decode diamond guesses to obtain
[sets $D_\delta$](../../../lean/TopologyByExample/Forcing/Tracked/Diamond.lean)
of terminal paths already terminal by height $\delta$, discarding
unsuitable guesses. At each $\alpha\geq\delta$, if $s$ adheres to
$D_\delta$ in the earlier projection, require every finite colour on
$D_\delta$ arbitrarily close to $s$.

These [colourings exist](../../../lean/TopologyByExample/Forcing/Tracked/Colour.lean).
Use a decreasing clopen base at $s$ and colour the successive annuli.
On annulus $m$ impose the track prescriptions for colours below $m$.
This suffices separately for each colour. Enumerate the countably many
requests for a colour in a neighbourhood on a guessed set. Assign each
one a sample in a fresh annulus, as close to $s$ as necessary. The sample
has terminal projection and so avoids the prescribed closed sets. On
each annulus we can separate the finitely many closed prescriptions,
including the sample if present, by clopens and extend to a locally
constant colouring.

If a path adheres to $D_\delta$ in the projection at $\delta$, it
[continues to adhere](../../../lean/TopologyByExample/Forcing/Tracked/Saturation.lean)
through all subsequent projections. At a successor stage only finitely
many tests are in question, and the $\omega$ option requires avoiding
only finitely many colours. At limits every basic set occurs earlier.

## The terminal subspace

Write $B_\alpha(p)=\{x\in X:x\restriction\alpha=p\restriction\alpha\}$.
These are nonempty closed subsets of $X$, decreasing in $\alpha$.
Every neighbourhood of $p$ contains a whole $B_\alpha(p)$. Two
consequences of the guesses have different preservation arguments.

* **Countable sets.** For any countable $D\subseteq X$ there is a
  $\delta$ with $D=D_\delta$. Thus $\overline D$ in $K$ is determined
  already at that projection. Its complement is a countable union of
  basic clopens. If $p\in R\cap\overline D$, then $B_\delta(p)\subseteq
  \overline D$.
* **Arbitrary sets.** If $D\subseteq X$ meets every $B_\alpha(p)$, some
  countable subset of $D$ has $p$ in its closure. Choose witnesses
  $x_\alpha$ in these intersections. Take a correct diamond guess for
  the codes of $D$ at a countable limit $\delta$ closed under the codes
  of these witnesses and under the heights needed for the decoded paths
  to be terminal. Then $D_\delta\subseteq D$ meets every
  $B_\alpha(p)$ for $\alpha<\delta$. This gives adherence at $\delta$
  and hence in $K$. Call this assertion about arbitrary $D$ the
  [closure condition](../../../lean/TopologyByExample/Forcing/Tracked/Space.lean).

For [countable compactness](../../../lean/TopologyByExample/Forcing/Tracked/Cluster.lean)
take a cluster point in $K$ of a sequence from $X$. If it is in $R$,
choose a height that works simultaneously for the closures of the
countably many tails. Any terminal path in the corresponding fibre
is then a cluster point in $X$.

The two assertions give [hereditary separability](../../../lean/TopologyByExample/Forcing/Tracked/Separable.lean)
of $X$. Given $D\subseteq X$, for each $p\in R$ choose a height $f(p)$
and a countable part of $D$ whose closure covers $D\cap B_{f(p)}(p)$.
If one fibre misses $D$ use the empty set, and otherwise apply both
assertions. Take a countable limit $\delta$ closed under $f$ on finite
paths with marks below $\delta$. Use the chosen countable sets for
these countably many paths and also hit each member of
$\mathcal B_\delta$ meeting $D$. This suffices at every live projection
by the choice of $f$, and at every terminal projection by the local
base property. In particular **every** adherence of a point of $K$ to
a subset of $X$ has a countable witness.

Consequently every open subset of $X$ is a countable union of clopens,
by applying the countable-set assertion to a countable dense part of
its complement. This gives [perfect normality](../../../lean/TopologyByExample/Forcing/Tracked/Bridge.lean).
For instance, to separate disjoint closed sets use the two clopen
covers of their complements, assigning each point to the first clopen
covering it in an interleaving of the lists. The space is noncompact
since $X$ is dense and proper in $K$.

## What survives without new reals

Preserve $\omega_1$ and add no countable subsets of old sets. The
[ground construction](../../../lean/TopologyByExample/Forcing/Tracked/Ground.lean)
has precisely the same paths and tests. The conclusions concerning
countable sets still hold. The compactness and scatteredness arguments
work again, including for new families of closed sets. The closure
condition for arbitrary sets needs a separate proof.

The following consequence of continuity applies even to a new compact
$G\subseteq R$. Fix $p\in G$. For at least one positive integer $i$
the set of $c$ with $p[c,i]\in G$ is bounded. Otherwise these closed
unbounded sets have a common $d$, and $p[d,i]\in G$ for every $i$.
Their limit $p[d,\omega]$ is terminal, a contradiction. Start the
[track](../../../lean/TopologyByExample/Forcing/Tracked/AvoidingLine.lean)
$t(c)=p[\max(c,c_0),i]$ beyond that bound and the domain of $p$.
Every countable initial segment of the track is contained in a clopen
set missing $G$, by compactness of closed ordinal intervals. Yet if a
countable $D\subseteq X$ has $p$ in its closure, the whole tail of the
track lies in $\overline D$, by determination at a countable height.
Every basic neighbourhood of $p$ is determined by boundedly many
earlier coordinates, so $t$ converges to $p$. Taking $G=\{p\}$
exhibits the uncountable tightness of $K$ at $p$.

## The two principles to force

Use a relation of being [far](../../../lean/TopologyByExample/Forcing/SequentialModels/FarRelation.lean)
on subsets of $\omega$. Think of $U\perp V$ as saying that two sets of
indices have images with disjoint closures. A free sequence consists
of pairs $A_\xi\perp H_\xi$ for $\xi<\omega_1$ such that at every
cut $\eta$, the $H_\xi$ for $\xi\leq\eta$ together with the $A_\xi$
for $\xi>\eta$ have the finite intersection property.

* **FP** gives a free sequence if every infinite set meets both members
  of some far pair in infinite sets.
* **[SQ](../../../lean/TopologyByExample/Forcing/CompactPoints/Principle.lean)**
  gives a free sequence if a sequentially compact family of points
  indexed by subsets of $\omega$, containing the natural numbers,
  omits a point. Points are represented
  by ultrafilters, with two representatives identified when no far pair
  separates them.

The [first principle](../../../lean/TopologyByExample/OpenProblems/Resolved/UniverseProperties/FarRelationRules.lean)
makes compact Hausdorff spaces of countable tightness sequentially compact.
The [second](../../../lean/TopologyByExample/OpenProblems/Resolved/UniverseProperties/CompactPointsRule.lean)
then gives $A$. Both requirements can be met by the same pair of
forcing steps. The issue is to make the choices preserve the closure
condition on $X$.

Write $Y$ for a list of points $k_\xi$, $\xi<\omega_1$, in which
each sequence has a cluster point, and $z$ for the point to approach.
In this notation a neighbourhood $W\subseteq\omega$ of an ultrafilter
$k$ has $W^c\perp H$ for some $H\in k$. When we ask for a listed point
*in* $W$ we require $W\in k_\xi$. One can shrink a neighbourhood so
membership in the smaller set makes the larger one a neighbourhood.
We use this convention for closures and products below. Work in the
case where the relation has no free sequence. Otherwise the requirement
is already met.

## The role of a track

For $E\subseteq X\times Y$ set
$$
 D(W)=\{x:\exists \xi\ ((x,k_\xi)\in E\text{ and }W\in k_\xi)\},\qquad
 G=\bigcap_{W\text{ around }z}\overline{D(W)}^K.
$$
Thus $G$ is the section over $z$ of the product closure. If $p\in G\cap R$,
then some **countable** $d\subseteq E$ has a section containing an entire
$B_b(p)$. This is the [section lemma](../../../lean/TopologyByExample/Forcing/Tracked/TrackFree.lean).

First suppose $p\in\overline{G\cap X}$. A countable part of $G\cap X$
suffices, and its closure covers a fibre. At each of these countably
many points, use first countability and the
[countable tightness argument for the list](../../../lean/TopologyByExample/Forcing/Tracked/Product.lean)
to witness product adherence by countably many pairs. The union works.

Otherwise restrict the first coordinate of $E$ to a clopen neighbourhood
of $p$ missing $G\cap X$. Now $p\in G\subseteq R$. Take a track $t$
as above. Every $D(W)$ has a countable subset adhering to $p$, so
$t(c)\in\overline{D(W)}$ for all sufficiently large $c$.
Yet, for each $\alpha$, there is a neighbourhood $W_\alpha$ for which
$\overline{D(W_\alpha)}$ misses the track up to and including $\alpha$.
Indeed, a clopen containing this part misses $G$. Use compactness
and the fact that the sets in the intersection defining $G$ are
downward directed.

Choose a neighbourhood $H_\alpha$ of $z$ with
$W_\alpha^c\perp H_\alpha$. Choose $d(\alpha)>\alpha$ large enough
that for each finite $F\subseteq\alpha+1$,
$$
 t(d(\alpha))\in\overline{D\left(\bigcap_{i\in F} H_i\right)}.
$$
There are only countably many requirements. Thin the pairs
$(W_\alpha^c,H_\alpha)$ to a sequence of length $\omega_1$ so each
later index exceeds $d(\alpha)$ for all earlier retained indices.
At a cut just after $\alpha$, the displayed adherence lets us find
a pair in $E$ with its second coordinate containing any finitely
many earlier inner sets, including $H_\alpha$ if requested, and
its first coordinate arbitrarily close to $t(d(\alpha))$. Choose
the neighbourhood to avoid the projections for any finitely many
later outer sets. The same ultrafilter then contains their complements.
This is a [free sequence](../../../lean/TopologyByExample/Forcing/Tracked/TrackFilter.lean),
a contradiction.

## Preparing the levels

The [preparatory forcing](../../../lean/TopologyByExample/Forcing/CompactPoints/ClosedPoset.lean)
uses countable subsets $r$ of the list with $z$ in their closures, ordered
by $s\leq r$ when $s\subseteq\overline r$. It is countably closed. This
alone [preserves the closure condition](../../../lean/TopologyByExample/Forcing/Tracked/Closed.lean).
Given a name for a set meeting every $B_\alpha(p)$, decide such a member
at each stage of a descending chain of length $\omega_1$. Take a countable
part of the decided values adhering to $p$ in the ground model. At a
countable bound on their indices a single condition has decided them all.

In the extension the decreasing levels $I_\alpha$ in the list refine
the closures of conditions in the generic filter, and shrink to $z$.
We need the following [joint condition](../../../lean/TopologyByExample/Forcing/Tracked/Joint.lean)
for each $p$. If $E\subseteq X\times Y$ meets every
$B_\alpha(p)\times I_\alpha$, its closure contains some whole
$B_b(p)\times I_b$.

For a generic condition $r$, restrict $E$ to points with second
coordinate in $\overline r$. This part adheres to $(p,z)$.
The section lemma gives a countable part already sufficient on a
whole fibre at $z$. Countable closure allows a stronger generic
condition $s$ to decide all these memberships. For the fixed name,
write $r\to s$ when $s\leq r$ and the pairs decided positively by $s$
with second coordinate in $\overline r$ adhere to every $(x,z)$ for
$x$ in some $B_b(p)$. This relation is available in the ground model.
Every condition in the generic filter has such a successor.

Fix $a$. There is a [dense alternative](../../../lean/TopologyByExample/Forcing/Tracked/Descend/Density.lean).
Either a condition has no successor, or for some $x\in B_a(p)$ all
points in the condition lie over $x$ in the closure of its positive
decisions. Indeed, if every refinement has a successor, form
$r_0\to r_1\to\cdots$ and choose $x$ in a fibre above $a$ and all
the witness bounds. Take the union of the positive decisions.
Its section at $x$, intersected with all $\overline{r_n}$, still
has $z$ in its closure. To see this, shrink any prescribed neighbourhood
of $z$. Choose a pair decided by $r_{n+1}$ with first coordinate
in the $n$th member of a decreasing local base at $x$ and second
coordinate in the smaller neighbourhood and $\overline{r_n}$.
A cluster point of these second coordinates works. A countable part
of the section still approaching $z$ now gives a lower bound with
the desired property.

The generic filter therefore gives, in each $B_a(p)$, a point $x$
whose section in the closure of $E$ contains a full level. Use the
closure condition to take countably many such $x$ adhering to $p$.
Bound their levels and use saturation of their closure to obtain
the [joint condition](../../../lean/TopologyByExample/Forcing/Tracked/Descend/Result.lean).

## Preserving closure at the point step

Consider a name for a subset of $X$ forced by $q$ to meet all
$B_b(p)$. A decision records an extension of $q$ and a member
forced into this set. The support records the listed points used
by the condition. For a prescribed $a$, call $(x,y)$ accessible
if in each neighbourhood box $U\times W$ at that pair we can
decide a member in $U$ while requiring every point added to the
support to lie in $I_a$ and in $W$.

**Finding a pair.** The [accessibility lemma](../../../lean/TopologyByExample/Forcing/Tracked/Accessible.lean)
gives accessibility on some whole paired level. By joint closure and
shrinking neighbourhoods, it suffices to find an accessible pair on
each paired level $b$.

Take a countable height $\delta>b$ closed under the bounds in the
[dense set argument for decisions](../../../lean/TopologyByExample/Forcing/Tracked/Offers.lean).
For $y$ in all $I_c$ with $c<\delta$, consider the possible decisions
in $B_b(p)$ adding points only in $I_a\cap I_c$ and in a neighbourhood
$W$ of $y$. Intersect the closures in $K$ of their sets of values over
all such $c,W$. Each set is nonempty by the choice of height. By
compactness the intersection $G_y$ is nonempty, and the graph is closed.

Suppose every $G_y$ misses $X$. Then the closure of their union also
misses $X$. At a terminal point a sequence of witnesses would suffice
by first countability, and a cluster point of their index points would
put that terminal point in a fibre of the graph. Thus the closure of
the union is a compact subset of $R$. Take a minimal closed subset of
it meeting every $G_y$. Remove an isolated point $t$ from this minimal
set. Some $G_y$ now misses what remains and, by compactness, this still
holds in a relative neighbourhood of $y$. So $t$ belongs to every kernel
on this [neighbourhood](../../../lean/TopologyByExample/Forcing/Tracked/KernelRegion.lean).

Use the countable family of neighbourhood refinements for the point
order there. They refine arbitrary neighbourhoods after restriction to
an earlier level $I_c$, $c<\delta$, and each meets the common levels
in the neighbourhood. For these countably many tests and levels,
$t$ adheres to the corresponding sets of decision values. Countable
tightness from $X$ and saturation give a whole fibre of terminal paths
in each such closure. Taking a common bound now puts a
[terminal point](../../../lean/TopologyByExample/Forcing/Tracked/Terminal.lean)
in a kernel, a contradiction. This point belongs to $B_b(p)$ by
closedness and provides the desired accessible pair.

**Bounding the decisions.** By CH rank the countable supports
injectively in $\omega_1$. Some height $\beta$ suffices for every box
at a pair on level $\beta$ to admit a decision of rank below $\beta$
with value in the first factor and new support inside the second.

Otherwise choose a failing box at each height. On some high paired
level every pair lies in [unboundedly many boxes](../../../lean/TopologyByExample/Forcing/Tracked/Boxes.lean).
Indeed, if the exceptional pairs met all levels, joint closure would
put an entire paired level in their closure. A
[countable subrelation suffices](../../../lean/TopologyByExample/Forcing/Tracked/JointCountable.lean)
after raising the level. Use countable subsets of the two factors
whose closures cover later levels, then countable tightness at each
of the countably many pairs. This contradicts the bound on indices
of boxes containing any of these exceptional pairs.

Choose $\delta$ above this threshold and closed under the accessibility
bounds for $a<\delta$. At a pair on level $\delta$, first countability
and the countable refinements on the list give a
[common refinement](../../../lean/TopologyByExample/Forcing/Tracked/Subbox.lean)
of unboundedly many failing boxes. In the second factor it suffices
to refine after imposing one level $I_a$, $a<\delta$. The refinement
contains a point in all earlier levels. Accessibility with this $a$
gives a decision working for unboundedly many boxes. Its fixed rank
[contradicts their choice](../../../lean/TopologyByExample/Forcing/Tracked/Catch.lean).

**Fusion.** For each of these countably many supports take decisions
for a countable dense subset of the attainable values, by hereditary
separability. This gives [countable lists](../../../lean/TopologyByExample/Forcing/Tracked/Representatives.lean)
of decisions that still work for all the required boxes. Choose the
lists in advance for each condition. A countable elementary submodel
containing this choice has all the decisions in each list for a
condition in the submodel, even when the box itself is external to it.

At the height of the submodel take a countable part of the fibre
adhering to $p$ and list local bases at its points. The
[point forcing fusion](../../../lean/TopologyByExample/Forcing/Tracked/Fusion.lean)
can now meet these tasks while attending to the promises of the
conditions. At each step refine the allowed set of new points and
use the list to decide a member in the required basic set. A lower
bound forces members in all these basic sets from the countable set
$X$ intersected with the submodel. This proves
[preservation at the point step](../../../lean/TopologyByExample/Forcing/Tracked/Points.lean).

## The final model

Use the [paired iteration](../../../lean/TopologyByExample/Forcing/Tracked/Iteration/Schedule.lean)
of length $\omega_2$ over a constructible ground model. Require joint
closure in the choice of the second order. If no qualifying list is
available, choose the trivial order. Properness and the argument that
the countable support iteration adds no countable sets of old objects
apply to these choices without assuming the success of the preparation.

The closure condition therefore persists by induction. At a
[limit](../../../lean/TopologyByExample/Forcing/Tracked/Limit.lean)
the possible decisions in an earlier extension still reach every
fibre, by density in the quotient. The inductive hypothesis supplies
a countable witness, already old. In a countable elementary submodel
one can choose such witnesses there. Saturation covers the fibre at
its height. Fusion through the countable list of basic sets as above
gives the result at the limit.

Now apply the [preparation argument](../../../lean/TopologyByExample/Forcing/Tracked/Prepared.lean)
in every earlier extension. Whenever a listed requirement needs a free
sequence and none has yet appeared, there is a qualifying list. Thus
the [last-model argument](../../../lean/TopologyByExample/Forcing/Tracked/Iteration/Result.lean)
gives both FP and SQ while preserving CH, the compactification and the
closure condition. This yields $A$ and the
[clopen witness to $¬N$](../../../lean/TopologyByExample/Forcing/Tracked/Final.lean)
in the same model. The interpretation of that witness is
[one-way](../../../lean/TopologyByExample/OpenProblems/Resolved/UniverseProperties/TrackedRule.lean).

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
