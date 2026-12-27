# Conjecture 5 after the two-core investigation

**Paused. The Polish existence question remains open here.** Call a
nontrivial Polish biconnected space without a dispersion point a
*candidate*. A dispersion set meets every nondegenerate connected
subset. The [CH construction](../conjecture-5-ch-counterexample.md)
does not provide a candidate. Its separable subspaces are totally
disconnected.

## What survives deletion (Lean)

[InfiniteRemoval](../../../lean/TopologyByExample/Theorems/InfiniteRemoval.lean)
proves that **every infinite subset of a candidate contains a countably
infinite subset whose complement is a candidate**. No closedness or
discreteness assumption on the prescribed set is needed. This controls
how sparsely one can delete points. It gives no simultaneous guarantee
for arbitrary unions of successful deletions.

The general theorem assumes second countability, complete normality
and preconnectedness after every finite deletion. Here is the proof
used in Lean, which shortens the [original proof](two-core-infinite-removal.md).

* A cut for a deletion consists of disjoint open sides covering its
  complement. For each pair of finite unions of basic opens test
  whether some cut contains the prescribed opens on opposite sides.
  These are countably many upward closed tests on deletions. Thin
  to a countably infinite set $B$ so each successful test still
  succeeds on every infinite subset of $B$ together with a fixed
  finite subset of $B$ depending on the test.
* Suppose a separator lies in $B$, with sides $P,R$. Exhaust $P$
  by increasing nonempty finite unions $U_n$ of basic opens and fix
  one nonempty basic open $V$ inside $R$. For the test $U_n,V$ take
  two disjoint infinite subsets with the same finite supplement.
  The cuts must disagree on a nonempty open set, since otherwise
  uniting corresponding sides gives a finite separator. Disagreement
  and agreement give a cut for $B$ separating a basic open $O$ from
  $W_n=U_n\cup V$.
* All but finitely many points of $B$ can individually be put on
  an open side opposite $W_n$ in some cut for $B$. Otherwise apply
  stability for $O,W_n$ to two disjoint infinite sets of exceptions.
  Intersect the sides containing $O$ and unite the opposite sides.
  Each exceptional point omitted by one cut must be on the opposite
  side of the other, outside the finite supplement. This again gives
  a finite separator.
* Except for the finite failures at zero, choose such cuts for the
  points of $B$ at indices tending to infinity. Add their point
  sides to $R$ and intersect $P$ with all their opposite sides.
  Inside each $U_n$ only finitely many intersections matter, so the
  resulting side is open. Both sides survive and only finitely many
  points remain uncovered.

For candidates reserve infinitely many points before thinning. If
the connected remainder acquires a dispersion point $p$, repeat
the theorem on the deleted set in the punctured original space.
The smaller deletion now leaves a connected space even after removing
$p$. A different dispersion point is excluded by the first remainder,
which stays connected after removing any point other than $p$.
Countability of the deletion gives Polishness. The connected deletion
in the [weighted and ideal versions](two-core-weighted-removal.md) is
formalized in `Theorems/WeightedRemoval`, with the versions
[retaining a candidate](../../deferred-proofs/candidate-deletions.md). Their thinning step must retain positive size in the ideal,
which infinitude alone does not ensure.

## What survives refinement

[PolishGraph](../../../lean/TopologyByExample/Theorems/PolishGraph.lean)
verifies two independent steps. Continuous approximants need only
converge coordinate by coordinate off a countable set, using countably
many continuous real coordinates separating the target points.
A closed exceptional graph then suffices for Polishness. Separately,
a continuous bijection lifting every preconnected Polish subspace to
a preconnected subspace preserves total disconnectedness in both
directions on $G_\delta$ sets. Indeed any connected witness downstairs
lies in a component closed relative to that set, hence Polish. This
handles all countable complements simultaneously.

The [countable graph construction](two-core-countable-graph.md)
itself is **informal**. It makes any countable marking closed discrete
while preserving connected Polish subspaces. The following are the
critical checks for a future formalization.

1. Unit vectors separate the marked graph uniformly. Off the marks,
   each fixed coordinate eventually decreases weakly on a neighbourhood.
   The limit has at most one positive coordinate. No norm limit of
   the approximants is needed.
2. For a proposed binary separation the unmarked mixed points are
   dense in the interface. Protected middle spheres exclude isolated
   marked mixed points, then Baire excludes an open countable part.
   At positive height the continuity point is relative to the unmarked
   interface. At the first crossing of $R=s-2\eta$, the protected
   multiplier just above the ratio has error at most $2^{1-j}$.
   Ball oscillation adds at most $2^{-j}$. The endpoint choice one
   uses the two outer protected spheres. Thus the annulus misses the
   interface and traps a nonempty clopen colour class.
3. At height zero localize the opposite colour on one spike between
   its protected zero spheres. The positive coordinate is bounded
   below there. Upper semicontinuity transfers this bound to every
   unmarked mixed point of the **new** indicator, contradicting step 2.
   Baire on the interface is why arbitrary connected sets are outside
   the conclusion.

## Principal informal reductions and restart

The [two-core equivalence](two-core-equivalence.md) and its
[finite extension](two-core-swaps.md) say that for **each fixed
positive integer** $m$, existence of a candidate is equivalent to
existence of one with $m$ disjoint closed discrete dispersion sets.
The space can change. If a Polish subcandidate has enough countable
sets, refine their union by the graph. Otherwise
[finite packing](two-core-finite-packing.md) gives a common ultrafilter
on traces, so pairs of connected witnesses meet on a countable carrier.
The strip and swap construction uses this stronger intersection
property. The finite conclusion does not assemble an infinite packing
on one candidate.

**Restart with the separator question** in the
[working synthesis](two-core-synthesis.md). In the two-core case,
can one find a nondegenerate connected Polish subspace with two
disjoint countable sets each meeting every countable closed separator
there? The Bernstein extension would give disjoint nondegenerate
connected sets. This sufficient step remains unproved. A dispersion
set meets connected sets, a different requirement from meeting
separators. The [shift model](two-core-shift.md) already admits the
two protections and therefore fails as a candidate. The synthesis
also records why recoding one colouring supplies finite prescriptions
even inside later atoms, while control of actual boundaries requires
the topology.

The [continuous threshold](two-core-threshold.md#the-unfinished-application-to-arbitrary-connected-subsets)
is the last unfinished route. For a connected set crossing a band,
some quasicomponent captures an interval of its heights in each
smaller strip. The intersection giving those heights may be
disconnected, so the argument cannot simply be iterated there.
The [research account](research-account.md) and [index](README.md)
retain the earlier failed constructions and obstacles.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
