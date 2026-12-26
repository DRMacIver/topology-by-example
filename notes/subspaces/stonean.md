# A Stonean ambient space and failure of strong zero-dimensionality

There is a nowhere dense subspace of a Stonean compactum in which two disjoint
zero sets cannot be separated by a clopen set. The ambient compactum is the
ultrafilter space of a large discrete set. In particular this argument gives
no conclusion about strong zero-dimensionality of subspaces of βℕ.

The formal statement is [`StoneanChains.exists_stonean_not_stronglyZeroDimensional`](../../lean/TopologyByExample/Wip/Subspaces/Stonean.lean).
The construction below uses finite sequences of heights with increasingly
fine spacing. A clopen separation would have to change colour at some step
of each sequence. At a limit of these changes the heights converge, forcing
the limit into the very subspace where the separation was meant to hold.

## Finite chains of labels

All discrete index sets used below are small types. Write βΩ for the space of ultrafilters
on Ω, and Â for its basic clopen indexed by A ⊆ Ω. This is compact Hausdorff and
extremally disconnected.

For each n construct a chain with n+1 possible heights in βΩ. This consists of an indexed
family e : D → βΩ with heights l : D → {0,…,n} locally constant on the family, together
with outgoing points r : I → βΩ and an ultrafilter μ on I. The outgoing points have
limit b along μ, with b outside their range. The closure of their range avoids e(D).
Near each rᵢ all labels have height n. Require the following for every red/blue colouring
of D in which height zero is red.

1. Either rᵢ belongs to the closure of the red points for μ-almost all i,
2. or there is a point p in both colour closures, outside closure(range r), having a
   neighbourhood where the labels have at most two consecutive heights.

The family e need not be injective. Local constancy means that near e(d) all e(d′)
have l(d′) = l(d). The colour condition is required even for colourings that disagree
at duplicate indices.

At n=0 take βℕ and label all principal points zero. Use as outgoing points one free
ultrafilter on each pairing column, with μ a fixed free ultrafilter on ℕ. Their closure consists
only of free ultrafilters since every principal point is open. The limit of the outgoing
points lies outside the family by disjointness of the columns. Condition 1 always holds.

For the induction step take Γ of cardinality greater than |ℕ × I × Ω|. Choose an
ultrafilter q on Γ avoiding the range of every map I × Ω → Γ. This is possible since
finitely many such ranges cannot cover Γ. Put X′ = β(Ω × Γ) and let π : X′ → βΩ be
the projection. The section s : βΩ → X′ assigns to x the Fubini product x ⊗ q.
In particular, W ∈ s(x) iff {a | {t | (a,t) ∈ W} ∈ q} ∈ x. Thus s is continuous,
πs = id and its range is closed.

Keep the old labels at s(e(d)). The new points of height n+1 are z(i,g), the image
of rᵢ by the map a ↦ (a,g(a)) for every g : Ω → Γ. Thus π z(i,g) = rᵢ.
Each s(rᵢ) lies in the closure of these new points with index i, since every W ∈ s(rᵢ)
allows the choice of a graph inside W for rᵢ-almost every a. Every z(i,g) lies off
s(βΩ), by the small size of g's range. Hence the new label is locally constant.
At s(e(d)) a neighbourhood of e(d) avoiding closure(range r) pulls back via π
to exclude all new points, so local constancy holds for all labels.

Index the next outgoing family by all F : I → (Ω → Γ), and put
w(F) = lim_{i→μ} z(i,F(i)). Every w(F) projects to b, so closure(range w) projects
to b. In particular, this closure misses each old and new label. It also misses
every s(rᵢ) and each lifted crossing point s(p) from condition 2. For a given F the
set of all values F(i)(a) is q-small. Its inverse image under the second coordinate
gives a clopen containing all z(i,F(i)), hence w(F), and avoiding s(βΩ). Therefore
only the new height occurs near w(F). The clopen here may depend on F.

Choose an ultrafilter μ′ on the set of F containing every set
{F | ∀ i, z(i,F(i)) ∈ Vᵢ}, with Vᵢ a neighbourhood of s(rᵢ) for each i.
These sets are nonempty by choice and closed under finite intersections. The limit
of w(F) along μ′ is s(b). Indeed, for a basic clopen W containing s(b), s(rᵢ)
belongs to W for μ-almost all i. Use Vᵢ = W for those i and the whole space
for the others. Then μ′-almost all F have w(F) ∈ W, since W is closed.
No w(F) equals s(b) by the preceding paragraph.

For any colouring of the enlarged family, first apply the dichotomy to the old
colours. An old crossing p lifts to s(p). Its neighbourhood of controlled heights
can be chosen to avoid closure(range r), so no new labels interfere after
taking the inverse image under π. Otherwise, μ-almost every rᵢ lies in the
closure of old red. If for any such i the point s(rᵢ) lies in the closure of
new blue, it is a crossing. Only heights n,n+1 occur near it by the outgoing
condition. If this never happens, choose Vᵢ to avoid the closure of new blue
for every such i, and the whole space for other indices. For μ′-almost all F,
μ-almost all z(i,F(i)) are then red, so w(F) belongs to the closure of red.
This finishes the induction.

## Constructing a continuous real function

Use a chain of heights 0 through n+1 for every n ∈ ℕ.
Take Ω to be the disjoint union of their discrete carriers Ωₙ. The maps
jₙ : βΩₙ → X = βΩ by ultrafilter pushforward have the following exact patching
property. For any choices Aₙ ⊆ Ωₙ, the basic clopen in X of the disjoint union
has preimage Âₙ under jₙ. In particular one may localize to one block.

Form the subset G of X × [0,1] consisting of all
(jₙ(eₙ(d)), lₙ(d)/(n+1)). Let C be its closure, and Y the set of x ∈ X with
a singleton C-fibre. Its unique value defines a continuous function h on Y.
For any closed B ⊆ [0,1], the preimage under h is the trace of the projection
of C ∩ (X × B), a closed set since [0,1] is compact. All labelled points
are in Y with their assigned values, by local constancy and the patching property.

Suppose a clopen subset of Y separates the zero and one fibres. Colour the labels
red on this subset and blue elsewhere. In every block the initial label is red
and the final label blue. Condition 1 is impossible, since no outgoing point
can see red near it. Thus choose crossing pₙ and a basic clopen neighbourhood
where the heights differ by at most one. Choose the normalized height tₙ of
a point there. Let (x,t) be the joint limit along a free ultrafilter on ℕ of
(jₙ(pₙ),tₙ). The point x is in the ambient closures of both colours by
continuity of jₙ and closedness of these closures. Therefore it belongs to
the projection of C, so has nonempty C-fibre.

For any ε>0 the heights in the chosen clopen neighbourhoods are eventually
within ε of t. Their normalized variation is at most 1/(n+1), and tₙ
tends to t along the hyperfilter. Patch those clopen neighbourhoods,
using the empty set on the exceptional indices, to obtain one clopen
containing x on which all G values are in the closed ε-ball of t.
The same holds for C by openness of that clopen and closedness of the ball.
Thus x has singleton C-fibre, so belongs to Y. Its simultaneous membership
in both relative colour closures contradicts clopenness. Both fibres are
zero sets, proving the claim.

## Why the choices suffice

- The induction needs avoidance of closure(range r) for the old crossing,
  stronger than merely missing the individual rᵢ. It is retained because every
  outgoing limit in the next chain projects to b, while b is in closure(range r).
- The step does not infer an extension of an arbitrary clopen colouring to βΩ.
  It propagates a colour by the stated ultrafilter dichotomy, which holds for
  arbitrary subsets of D. No normality of the labelled subspace is assumed.
- Projection distinguishes old label locations and outgoing limits from one
  another where necessary. The graph lifts share a projection with s(rᵢ).
  The second-coordinate clopen, depending on the whole
  selector F, gives the extra distinction at w(F).
- Only finitely many constraints on F are imposed at once in constructing μ′.
  Each such constraint is a box involving all i, and the pointwise intersections
  are neighbourhoods. The choice of an appropriate graph for each i follows
  from the ultrafilter product definition, including at indices where the vertical
  slice is empty on an rᵢ-small set.
- The topology at infinity is handled by one clopen patched from the blocks
  for each ε. An arbitrary open union would not suffice because x need not
  be inside any of the original blocks. The label graph itself need not be dense
  in X × [0,1], nor do all points of X have a unique fibre.
- The limits in the ultrafilter spaces are ultrafilter limits. The argument never
  needs a nontrivial converging sequence in βΩ.

## Lean version of the argument

The finite induction uses the equivalent membership formulation of closure.
A point p in βΩ belongs to the closure of red precisely if for every A ∈ p there is a
red d with A ∈ e(d). A basic neighbourhood of p avoids the outgoing family
precisely if some A ∈ p belongs to no rᵢ. The limit b is μ.bind r. It suffices
to see that μ′.bind w lies outside the range w, by testing against the
complement of each selector's small range, without needing the precise
description s(b).

For the final subspace it suffices to use all p such that each A ∈ p meets
some label and there exists a real t to which the labels near p converge.
Explicitly, for every ε > 0 some A ∈ p has |value(d) − t| < ε whenever
A ∈ e(d). This criterion implies uniqueness of t and continuity of the
selected value h. Indeed, fix a test A giving ε/2 control at p. For p′
containing A choose a test B giving ε/2 control at p′. There is a label
whose ultrafilter contains A ∩ B. Comparing its value to both h(p)
and h(p′) proves the claim. Every original label has such a test by
local constancy. At the common limit of crossings the patched tests
above give convergence to the ultrafilter limit of normalized heights.

## The nowhere dense placement

All the outgoing points are free ultrafilters. This holds at the base by
construction. At the next step the projection of an outgoing point to
the first coordinate is a limit of free ultrafilters. Such a limit is
free, since no singleton belongs to any of them. In any positive-length
chain each label is free as well. A lifted old point has second projection
q, which avoids singletons by its small-range condition. A new label
projects onto the free outgoing point with the same index. Consequently
each label in the disjoint union is free, since inclusion of one block
is injective. If the closure of the locus of convergence contained a
nonempty open set, it would contain a principal point by density. The
basic open at that point given by its generating singleton must then meet
the locus. By the definition of the locus this same singleton would
belong to a label, a contradiction.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
