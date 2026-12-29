# Capturing and free sets under GCH

The [model](../../../lean/TopologyByExample/Forcing/SplittingLimit/Result.lean)
has $N$ and fails both $A$ and $B$. These give the last two
counterexamples in the [CH and GCH table](conditional.md#gch-and-ch).

* Every perfectly normal countably compact space is compact.
* Some infinite completely normal compact Hausdorff space is hereditarily
  separable and has no nontrivial convergent sequence.

The second space has countable tightness and is neither sequential nor
sequentially compact. Use an injective sequence for the latter assertion.
A compact sequential space is sequentially compact.

## The two principles

The [point family argument](../../../lean/TopologyByExample/Theorems/PointFamilies/Principle.lean)
gives $N$ from the assertion that every point family has an uncountable
free set. A point is described by the traces on a sequence of a countable
neighbourhood base, so its description is a real. In a counterexample to
$N$ the closure of some sequence is noncompact. The point family obtained
there would have an uncountable discrete subspace. In a perfectly normal
space a discrete subspace is a countable union of closed discrete sets.
These are finite by countable compactness.

For the second conclusion use [capturing](../../../lean/TopologyByExample/Theorems/FanGuessing/Principle.lean).
Take a nonempty closed $K⊆2^{\omega_1}$ with no point determined by a
countable initial segment. Say that $\delta$ captures $Y⊆K$ if, whenever
$x↾\delta$ is a limit point of the restrictions of $Y$ to $\delta$,
$x$ is a limit point of $Y$. For each sequence $(y_i)_{i<\omega_1}$
in $K$ require stationarily many $\delta$ capturing the points with
$i<\delta$.

A left-separated sequence is impossible. For a suitable capturing
$\delta$, the restriction of $y_\delta$ is a limit point of the earlier
restrictions. For each finite pattern record a first occurrence if any, and
two occurrences and a coordinate distinguishing them if possible.
Choose $\delta$ closed under these choices. Every pattern of $y_\delta$
on coordinates below $\delta$ occurs earlier, hence occurs at least twice.
Thus it occurs twice earlier with distinct restrictions. This proves
hereditary separability.

For complete normality take countable dense subsets of two separated
sets. Capture each dense subset above a bound distinguishing their
points. Capturing a fixed countable subset persists at larger ordinals
once its points have distinct restrictions. Also arrange that each
chosen point has a basic neighbourhood, using coordinates below the
bound, missing the opposite set. In the countable projection the
two sets are separated. Indeed a projected point in the closure of
the opposite dense subset either equals the projection of a chosen
point, ruled out by that neighbourhood, or is a limit point, ruled
out by capturing. Pull back separating open sets from the metric
projection. Finally, if distinct terms of a sequence converge,
capture its range at a height distinguishing the points and their
limit. Splitting the limit above this height gives a second limit
point of the range.

## Keeping the tests during forcing

The difficulty is that an iteration adding no reals can still add
sequences of length $\omega_1$ and branches of length $\omega_1$.
The [inverse system](../../../lean/TopologyByExample/Forcing/SplittingLimit/Levels.lean)
consists of closed levels in the countable binary cubes, with onto
restriction maps. Every word eventually splits. In each extension
use **all** branches through these levels for $K$.

There is also a register of perfect sets at countable levels.
A registered set at level $\alpha$ stands for its entire preimage
at each later level. Call this a plate. Every nonempty perfect set $F$ on
a level has a plate with the following property. Each cylinder
meeting the plate contains a whole fibre over some $t∈F$.
Consequently every closed set projecting onto $F$ contains the
plate at the relevant later level.

At height $\delta$ of a countable elementary submodel apply two
[tests](../../../lean/TopologyByExample/Forcing/SplittingLimit/Tests.lean)
to the information read in that model. In both tests consider a
point $t$ at level $\delta$ and cylinders about arbitrary lifts of
$t$ at later levels.

1. For a list of points projected to $\delta$, if $t$ is a limit
   point of those projections, each such cylinder contains an
   entire $\delta$-fibre over a different point of the list.
2. For a family of plates, if $t$ is in the closure of their union
   at level $\delta$, there is a sequence of plates from the
   family such that in each such cylinder all sufficiently late
   plates supply an entire $\delta$-fibre distinct from the fibre
   of $t$.

The first test gives [capturing](../../../lean/TopologyByExample/Forcing/SplittingLimit/Capture.lean)
when there are such submodels containing any prescribed parameters.
Include the sequence and a function under which $\delta$ must be
closed. The whole-fibre conclusion works regardless of which branches
the names for the earlier terms select. The second test is needed in
the preservation argument.

## How the iteration is arranged

The [ground construction](../../../lean/TopologyByExample/Forcing/SplittingLimit/Build/Result.lean)
takes place in a constructible model. Diamond supplies [guesses](../../../lean/TopologyByExample/Forcing/SplittingLimit/Diamond.lean)
for all the tests from a submodel at once. CH suffices to
[schedule](../../../lean/TopologyByExample/Forcing/SplittingLimit/Build/Calendar.lean)
the countable codes. Alongside the fixed guesses one schedules
countable trees of possible choices, so that a path meeting preliminary
conditions can be replaced by one passing the full tests. There is
also a lower limit requirement for sequences of registered sets.

At a split, choices made to satisfy an earlier test must still work
near both lifts of the splitting point. The construction retains
finite sets of witnesses so later splits can serve both lifts. The
[selection of witnesses](../../../lean/TopologyByExample/Forcing/SplittingLimit/Build/Batches.lean)
at index $n$ supplies at least $n^2$ points for each of up to $n$ neighbourhood
requirements. A [diagonal choice](../../../lean/TopologyByExample/Forcing/SplittingLimit/Build/Diagonal.lean)
separates groups of witnesses to give both values of the new bit
while retaining arbitrarily many witnesses near the lifts.

Forcing now handles the possible point families in a
[countable support iteration](../../../lean/TopologyByExample/Forcing/SplittingLimit/Iteration.lean)
of length $\omega_2$. Each relevant name is considered at a later
limit stage. The test at an intermediate stage is a property of a
[countable trace](../../../lean/TopologyByExample/Forcing/SplittingLimit/Trace.lean)
of a generic filter. A table read using this trace specifies both
projected points and families of plates. Keeping the trace good
means passing the two tests for every such table in the submodel.

Here are two places where the auxiliary perfect sets enter the proof.

* A name for a point can describe a fresh branch. At a countable
  level consider the words whose every finite pattern is attainable
  by extensions in the submodel respecting a prescribed neighbourhood
  constraint on the forcing.
  The [fresh branch argument](../../../lean/TopologyByExample/Forcing/SplittingLimit/AtPoint/Fresh.lean)
  uses a perfect set of such words. A plate supplied by the register
  turns approximation of a word below the countable level into a hit
  in a specified cylinder higher up. Recurrence permits shrinking
  the neighbourhood constraint.
* A single plate must work against the possible restrictions on future
  extensions. The [uniformity argument](../../../lean/TopologyByExample/Forcing/SplittingLimit/AtPoint/Uniform.lean)
  uses the lower limit test at a common adherence point of plates.
  Take a convergent subsequence of the corresponding points of
  the forcing family. At its limit one obtains the tests for a
  whole fibre. Bounding the ranks for a countable sample yields
  the uniform choice.

This gives the [successor step](../../../lean/TopologyByExample/Forcing/SplittingLimit/AtPoint/Common.lean).
At a limit the [induction on traces](../../../lean/TopologyByExample/Forcing/NoNewReals/TraceInduction.lean)
keeps the choices coherent along a sequence of earlier stages. The
[conclusion](../../../lean/TopologyByExample/Forcing/SplittingLimit/Preservation.lean)
is that there are still enough good submodels in the extension.
Thus we obtain capturing and free sets for all point families
simultaneously. Fusion adds no reals, and the size bound and
$\aleph_2$ chain condition give [preservation of GCH](../../../lean/TopologyByExample/Forcing/NoNewReals/GCH.lean).

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
