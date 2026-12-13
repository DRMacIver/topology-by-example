# The sequential topology and a hierarchy of coarsenings

[Research handoff](README.md) · Informal argument

Assume X is nontrivial biconnected CDH Polish. Write Y for the
coarser invariant regular topology from [uniform](uniform.md). We use the
partition extension in [dispersion](dispersion.md).

## Interpolation for any invariant coarsening

The first lemma is formalized for general monotone closed-valued operators
in [CdhInterpolation](../../../lean/TopologyByExample/Theorems/CdhInterpolation.lean)
as `exists_open_image_subset_interior`. In the application below T-closures
are X-closed since T is coarser, and invariance gives equivariance of closure.

Let T be any coarser Hausdorff topology preserved by all X-homeomorphisms.
Write F(U) for T-closure. For each X-open W about x there exists an
X-open V about x with F(V) contained in int_X F(W).

Otherwise choose a decreasing X-base V_n at x and points
p_n in F(V_n) outside int_X F(W). Use CDH to send these points into
a dense set avoiding the X-boundaries of F(B) for all members B of
one fixed countable X-base. For the resulting homeomorphism h choose
B about h(x) inside h(W). For large n, h(p_n) belongs to F(B), hence
to int_X F(B), a contradiction.

Thus the sets int_X F(B) for basic B form a countable base of a
metrizable topology T+ intermediate between T and X (for containment
of T this uses only that T is regular, which we assume henceforth).
Indeed at a point in the intersection take an X-open B inside it,
so its closure lies in both original closed sets and its X-interior
lies in both original interiors. Interpolation gives regularity,
since the sets F(B) are closed and form a neighbourhood base.
The construction is intrinsic and invariant.

## A final topology property peculiar to Y

Suppose F_n is an increasing sequence of Y-closed sets whose X-interiors
cover X. A set A is Y-closed if its intersection with each F_n is
relatively Y-closed. To see this take x outside A and include x in
each F_n by discarding a finite prefix. In F_0 separate x from A there
by two relatively Y-open sides with countable closed remainder, using
the partition extension. Inductively in F_(n+1) minus the old remainder,
the previous two sides are disjoint closed subsets, since they partition
what remains of F_n. Add A in the new domain to the second closed set.
This keeps the two sets closed and disjoint. Extend again, with a new
countable remainder, keeping all old assignments and the old remainder.
For clarity, in any subspace choose a countable cover by relatively
open sets with countable relative boundaries, each labelled so that
its relative closure misses the opposite prescribed closed set.
For each cover element subtract the closures of earlier elements
of the opposite label. The resulting open sets of different labels
are disjoint, and cover the prescribed sets by the closure condition.
Only points on the countably many boundaries can be missed, by
considering the first cover element containing a point. This version
works even with isolated points. Empty sides are allowed.

The resulting sides are X-open by the interior cover and exact
agreement at later stages. They cover off a countable set. Thus the
X-regularization of the side of x is Y-open and misses A since A is
in the opposite X-open side. This proves the assertion.

## Convergence and sigma-compact sets

Write Z = Y+. Every Z-locally finite family of Y-closed sets has
Y-closed union. Indeed cover X by countably many Y-closed sets with
Z-interiors covering, each meeting only finitely many members, using
the closed neighbourhood base above. Take finite initial unions and
apply the final topology property.

More generally every Z-closed sigma-compact subset A of Z is Y-closed.
Write A as a countable union of compact sets K_n. Given p outside A,
use finitely many Y-closed Z-neighbourhoods to cover each K_n by
their Z-interiors, missing p and staying within Z-distance 1/(n+1)
of A in a fixed compatible metric. Their union L is Y-closed:
at each point of A there is a Y-closed Z-neighbourhood inside L,
and outside A there is one meeting only finitely many of the chosen
sets. Again take a countable cover by interiors of these neighbourhoods
and apply the final property to finite initial unions. Thus p is
outside the Y-closure of A.

In particular convergence of sequences in Y and Z is identical.
A sequence converging in Y but not Z has a subsequence outside
a Z-neighbourhood of its Y-limit. Its range has no Z-accumulation
point since any such point would be a Y-cluster point distinct from
the limit. The range is countable and Z-closed, so Y-closed, impossible.
Thus Z is exactly the sequential modification of Y, since Z is metric.

## Dimension and what remains

For any countable X-dense D, Z minus D is almost zero-dimensional.
Indeed Y minus D is zero-dimensional by its base, and the closed
neighbourhood base in Z consists of Y-closed sets. Thus the traces
are intersections of clopens. In particular dim Z is at most two
by the almost zero-dimensional bound and the dimension sum inequality.
If X is infinite-dimensional then Z is meagre by the fusion argument
of [uniform](uniform.md) applied to Z. Also Y cannot be sequential in this
case: if Y equals Z, any X-open W contains a nonempty Y-open set
provided every X-open U has Y-closure with nonempty Y-interior.
That condition follows immediately from Y = Y+, and the fusion
argument therefore gives X = Y.

Iterate T -> T+ starting with Y, taking the topology generated by
the union at countable limits. At positive countable stages all
topologies are metrizable with countable bases. At a limit take the
union of the earlier metric bases. They refine one another in the
sense that each earlier open set is open at every later stage.
Regularity follows by shrinking in the stage providing a given
basic neighbourhood. The iteration reaches
X at a countable stage. Indeed for each basic X-open B the successive
closures form a decreasing family of X-closed sets. Each family
stabilizes by a countable stage by second countability, and we can
take one countable stage for all B. Hence two successive applications
of the construction give the same topology. At a fixed point each
nonempty X-open has closure with nonempty interior in that topology,
so fusion again gives equality with X.

At a finite stage n starting with Z at n=1, dim is at most 2^n
on the full space. Indeed off D at stage 1 the dimension is at most
one, so this part is the union of two zero-dimensional subspaces.
At every step any zero-dimensional subspace in the old topology is
almost zero-dimensional in the next one by restriction of the closed
neighbourhood base. Thus the number of zero-dimensional pieces off D
at most doubles at each step by the metric dimension decomposition
theorem. Add D as one more piece. An infinite-dimensional example
therefore requires strict changes at every finite step.

---

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
