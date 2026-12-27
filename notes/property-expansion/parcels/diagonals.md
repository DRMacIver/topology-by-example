# Points and diagonals

The [closed pseudocharacter bounds](../../../lean/TopologyByExample/Cardinals/ClosedPseudocharacterBounds.lean)
apply to Hausdorff spaces. The [deleted square](../../../lean/TopologyByExample/Cardinals/DeletedSquareBounds.lean)
and [i-weight](../../../lean/TopologyByExample/Cardinals/IWeight.lean) arguments give
bounds on the diagonal degrees. For powers see
[point and diagonal families](../../../lean/TopologyByExample/Cardinals/DiagonalPowers.lean)
and [separating functions](../../../lean/TopologyByExample/Cardinals/IWeightPowers.lean).

* Measure closed pseudocharacter by families of open neighbourhoods whose
  closures intersect in one point. Existence at each point gives Hausdorff
  separation by the complement of a closure. A neighbourhood basis works
  in any Hausdorff space. Conversely the same family without closures
  bounds ordinary pseudocharacter. Shrinking the neighbourhoods shows
  equality in regular Hausdorff spaces. In general, cover the complement
  of each ordinary isolating open by opens disjoint from neighbourhoods of
  the distinguished point. A subcover bounded by the Lindelöf degree gives
  a bound on closed pseudocharacter by the larger of ordinary
  pseudocharacter and Lindelöf degree.
* For almost hereditary Lindelöfness apply selection to the union of
  open neighbourhoods separated from one point. In Hausdorff spaces the
  selected closures cover the complement of the point and miss the point.
  Their complements show it is a countable intersection of opens. In
  Urysohn spaces one can start with disjoint closed neighbourhoods,
  obtaining countable closed pseudocharacter. Pairwise disjoint open
  sets require one selection per member. Open subspaces inherit the
  property since ambient closure restricts to relative closure.
* In the orientation space the vertices with at most a fixed number of
  extra arrows form a closed discrete subspace. Prescribe more outgoing
  arrows from one vertex than this bound. The result isolates that vertex
  among all the vertices at this level. Consequently every set is a
  countable union of closed sets. Every two nonempty opens have intersecting
  closures by avoiding finitely many targets, so maps to Urysohn spaces
  are constant. For a cover by cylinders prescribing one outgoing arrow
  per vertex, a point belongs to only finitely many chosen cylinders.
  A plain vertex belongs only to its own, so countably many points fail
  to have a covering star for uncountably many names.
* Measure the diagonal by the number of open neighbourhoods whose
  intersection is the diagonal. For the regular version intersect their
  closures. These exist on T₁ and Urysohn spaces respectively. In the
  regular case the complement of a product of disjoint closed
  neighbourhoods contains the diagonal, and conversely a rectangular
  neighbourhood missing the closure of a diagonal neighbourhood has
  factors with disjoint closures. Take sections for the point bounds.
* Measure i-weight by real-valued continuous functions separating points.
  The evaluation map is an injection into a product of lines. In the
  converse direction choose a single separator for each pair of network
  elements whose images lie in disjoint intervals, giving a bound by
  network weight in functionally Hausdorff spaces. Countable i-weight
  gives a separable metrizable compression and conversely. The inverse
  images of open strips about the real diagonal bound regular diagonal
  degree. More generally choose separating open sets or pairs of opens
  for points of the deleted square and use a subcover to get bounds
  in terms of its Lindelöf degree.
* All the separating families pull back along continuous injections.
  In products use each prescription on one coordinate. In a sum add
  one condition to distinguish components. For powers take one family
  per coordinate and bound their union by cardinal multiplication.
  For the countable forms keep empty factors separate in converses.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
