# The formal proof of the Malliaris–Shelah equality

The [external theorem plan](../../plans/unified-completion-history.md)
proposed taking the equality of the pseudointersection number and tower
number as an unproved input for T23. The theorem in
`Axioms/PseudoIntersectionTower` proves it for the two definitions in
`Axioms/SetTheoryFoundation` and `Axioms/TowerNumber`. The library already
proved the easy inequality, by viewing a tower as a family with the strong
finite intersection property.

The strategy follows the cuts and colourings in
[Ulrich, §§2–4](https://arxiv.org/abs/1810.09426). The implementation replaces
the model-theoretic setting by finite sets of possibilities in each row
indexed by a natural number. All comparisons hold modulo finite on some
infinite set of rows. We can shrink that set at any stage because fewer
than 𝔱 successive refinements have a common infinite almost subset.

* `select_small` applies 𝔭 to the countable disjoint union of finite rows.
  Each requirement defines a set of pairs consisting of a row and a possible
  value in it. Eventual finite satisfiability gives the strong finite
  intersection property. A pseudointersection projects onto infinitely many
  rows. Retaining one pair per such row gives the desired selector.
  `select_chain` uses the same argument with 𝔱 for decreasing sets of possible
  values. The finite fibres make all exceptional sets of pairs finite.
* `Words.branch` uses small selection at each stage of a recursion of length
  𝔭, then decreasing selection at its end under the assumption 𝔭 < 𝔱.
  The hypothesis in `Compatible` only asks for a common letter for each
  finite list. In `no_selector` the list includes every member of a family
  witnessing 𝔭 after deletion of every finite initial segment.
* `exists_gap` records the last failed requirement before a threshold.
  If the resulting gap could be filled on any infinite subsequence, the
  corresponding letters would form a pseudointersection. The gap therefore
  persists under arbitrary thinning. Deciding each comparison of lower
  endpoints takes only 𝔭 many steps.
* `Gap.basis` obtains a cofinal family of lower endpoints of least size κ.
  If that size were 𝔭 we could take increasing lower endpoints matched with
  the decreasing upper endpoints and fill the gap by `select_chain`.
  A finite family would have an eventual upper bound below all the upper
  endpoints. Thus κ is infinite and strictly smaller than 𝔭.
* `pair_colours` injects the predecessors of each ordinal below κ⁺ into κ.
  Labelling the vertices by κ labels leaves a fibre of cardinality κ⁺, and
  hence a pair in it of colour at least the common label.
* `Assignments.select` assigns values to the upper endpoints. Each value
  lies eventually below every upper endpoint. Each pair has maximum at
  least a prescribed lower endpoint. At each step the set of allowed tables
  must still realize every admissible assignment to finitely many named
  vertices and all future positions. The proof of `Free.restrict` extends
  an assignment on a smaller set by putting the current upper bound at
  the extra named vertices. This is where the maximum on a pair matters.
* For colour ξ choose a lower endpoint strictly bounding all members of
  the cofinal family up to and including ξ. Decide all comparisons between
  the assigned values and the cofinal family by thinning once more. The gap
  forces each value to be bounded by some member of that family. Its index
  is a label. Two vertices of common label at most their pair colour now
  contradict their prescribed bound.

The proof makes no assumption on the cofinality of 𝔭. Its regularity follows
from the result and the regularity of 𝔱. The same argument does not address
the generalized questions 0220 or 0625, whose definitions use intersections
of fewer than an uncountable cardinal many sets.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
